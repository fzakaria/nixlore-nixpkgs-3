From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.82.1 -> 0.83.0
Date: Thu, 29 Nov 2018 12:57:12 +0000
Message-ID: <51224.c442824069@nixpkgs.nixlore.dev>
In-Reply-To: <51224@nixpkgs.nixlore.dev>
References: <51224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51224#issuecomment-442824069
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm being spammed with this message every second after the upgrade:

```
 2018-11-29 20:45:55 ERROR (MainThread) [aiohttp.server] Error handling request
 Traceback (most recent call last):
   File "/nix/store/bydjasqfss5fpjxy176gy4g1l13n77mv-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/web_protocol.py", line 390, in start
     resp = await self._request_handler(request)
   File "/nix/store/bydjasqfss5fpjxy176gy4g1l13n77mv-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/web_app.py", line 366, in _handle
     resp = await handler(request)
   File "/nix/store/bydjasqfss5fpjxy176gy4g1l13n77mv-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/web_middlewares.py", line 106, in impl
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/static.py", line 66, in staticresource_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/real_ip.py", line 34, in real_ip_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/ban.py", line 66, in ban_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/auth.py", line 97, in auth_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/real_ip.py", line 34, in real_ip_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/ban.py", line 66, in ban_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/auth.py", line 97, in auth_middleware
     return await handler(request)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/http/view.py", line 112, in handle
     result = handler(request, **request.match_info)
   File "/nix/store/agxkzg2cmfymlhf593z88s5h5naw1jjx-homeassistant-0.83.0/lib/python3.6/site-packages/homeassistant/components/api.py", line 191, in get
     user = request['hass_user']
   File "/nix/store/bydjasqfss5fpjxy176gy4g1l13n77mv-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/web_request.py", line 201, in __getitem__
     return self._state[key]
 KeyError: 'hass_user'
```

Downgrading makes things work again.
