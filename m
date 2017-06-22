From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua packages: propagate libs with a setupHook
Date: Thu, 22 Jun 2017 21:37:30 +0000
Message-ID: <25846.c310509856@nixpkgs.nixlore.dev>
In-Reply-To: <25846@nixpkgs.nixlore.dev>
References: <25846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25846#issuecomment-310509856
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orbekk  For what it's worth I have cherry picked this commit, on Linux and the lua interpreter still cannot find the cjson lib, here's a paste:

nix@salo:~/badger$ nix-shell -p lua -p luaPackages.cjson --command lua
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

Let me know if there's anything I can help with, I'd be interested in seeing this merged.
