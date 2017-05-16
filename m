From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should lua have a setupHook?
Date: Tue, 16 May 2017 14:39:51 +0000
Message-ID: <25830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25830
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Lua packages don't have a setupHook, so I don't understand how to use its libraries correctly. I included an example below.

My specific use case is to run weechat scripts written in lua that rely on system libraries. If I understand correctly, a setupHook could add the LUA_CPATH and LUA_PATH to the shell environment and make this work.

I can submit a pull request to add the setupHook if there are no objections.

### Steps to reproduce
```
orbekk@shape ~> nix-shell -p lua -p luaPackages.cjson

[nix-shell:~]$ lua
Lua 5.2.3  Copyright (C) 1994-2013 Lua.org, PUC-Rio
> require 'cjson'
stdin:1: module 'cjson' not found:
        no field package.preload['cjson']
        no file '/usr/share/lua/5.2/cjson.lua'
        no file '/usr/share/lua/5.2/cjson/init.lua'
        no file '/usr/lib/lua/5.2/cjson.lua'
        no file '/usr/lib/lua/5.2/cjson/init.lua'
        no file './cjson.lua'
        no file '/usr/lib/lua/5.2/cjson.so'
        no file '/usr/lib/lua/5.2/loadall.so'
        no file './cjson.so'
stack traceback:
        [C]: in function 'require'
        stdin:1: in main chunk
        [C]: in ?
> 

[nix-shell:~]$ nix-instantiate --eval --expr 'with import <nixpkgs> {}; with luaPackages; getLuaCPath cjson'
"/nix/store/hlcqwyzqi6zfn833g6vm29wfsfiid3xr-lua5.2-cjson-2.1.0/lib/lua/5.2/?.so;/nix/store/hlcqwyzqi6zfn833g6vm29wfsfiid3xr-lua5.2-cjson-2.1.0/share/lua/5.2/?.so"

[nix-shell:~]$ export LUA_CPATH="/nix/store/hlcqwyzqi6zfn833g6vm29wfsfiid3xr-lua5.2-cjson-2.1.0/lib/lua/5.2/?.so;/nix/store/hlcqwyzqi6zfn833g6vm29wfsfiid3xr-lua5.2-cjson-2.1.0/share/lua/5.2/?.so"

[nix-shell:~]$ lua
Lua 5.2.3  Copyright (C) 1994-2013 Lua.org, PUC-Rio
> require 'cjson'
> 

```
## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre107265.0afb6d789c
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25830
