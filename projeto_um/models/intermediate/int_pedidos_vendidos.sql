{{
    config(
        tags=['vendas']
    )
}}

with pedidos as (
    select * from {{ ref('stg_pedidos') }}
)

, categorias as (
    select * from {{ ref('stg_categorias') }}
)

, clientes as (
    select * from {{ ref('stg_clientes') }}
)

, itens_pedidos as (
    select * from {{ ref('stg_itens_pedidos') }}
)

, produtos as (
    select * from {{ ref('stg_produtos') }}
)

, pagamentos as (
    select * from {{ ref('stg_pagamentos') }}
)

, joined as (
    select
        pedidos.data_pedido
        , clientes.nome
        , clientes.email
        , pagamentos.valor
        , pagamentos.metodo
        , pagamentos.status
        , pagamentos.data_pagamento
        , produtos.nome as nome_produto
        , categorias.nome as nome_categoria
        , itens_pedidos.quantidade
        , itens_pedidos.preco_unitario
    from pedidos
    left join clientes on pedidos.cliente_id = clientes.id
    left join pagamentos on pedidos.id = pagamentos.pedido_id
    left join itens_pedidos on pedidos.id = itens_pedidos.pedido_id
    left join produtos on itens_pedidos.produto_id = produtos.id
    left join categorias on produtos.categoria_id = categorias.id
)

select 
    * 
from joined
