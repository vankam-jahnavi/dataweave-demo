%dw 2.0
output application/json
---
payload.data map ((item, index) -> {
    "type" : item."type",
    "transformedContent" : if(item.content is String)upper(item.content)  else if(item.content == 42)(item.content * 2)  else if(item.content == true)not item.content else if(item.content is Array)(item.content map ($ * 10))  else if(item.content is Object) (item.content mapObject(upper($$)) : upper($))  else ""
} )
