From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lua: consolidate setup hooks
Date: Mon, 26 Aug 2019 14:03:54 +0000
Message-ID: <67239.c524873456@nixpkgs.nixlore.dev>
In-Reply-To: <67239@nixpkgs.nixlore.dev>
References: <67239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67239#issuecomment-524873456
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick test:
```
~/nixpkgs$ nix-shell -I nixpkgs=./. -p luajit.pkgs.cjson

[nix-shell:~/nixpkgs]$ echo $LUA_PATH
/nix/store/7kmls9ynfllvdny4qdf7vbljsa3jg3cx-luajit-2.1.0-beta3-lua-cjson-2.1.0.6-1/lib/lua/5.1/?.lua;/nix/store/7kmls9ynfllvdny4qdf7vbljsa3jg3cx-luajit-2.1.0-beta3-lua-cjson-2.1.0.6-1/share/lua/5.1/?.lua;/nix/store/7kmls9ynfllvdny4qdf7vbljsa3jg3cx-luajit-2.1.0-beta3-lua-cjson-2.1.0.6-1/share/lua/5.1/?/init.lua;/nix/store/7kmls9ynfllvdny4qdf7vbljsa3jg3cx-luajit-2.1.0-beta3-lua-cjson-2.1.0.6-1/lib/lua/5.1/?/init.lua;/nix/store/kqfhcx0z02ylx38af3maj8ddfsff42l0-luajit-2.1.0-beta3/lib/lua/5.1/?.lua;/nix/store/kqfhcx0z02ylx38af3maj8ddfsff42l0-luajit-2.1.0-beta3/share/lua/5.1/?.lua;/nix/store/kqfhcx0z02ylx38af3maj8ddfsff42l0-luajit-2.1.0-beta3/share/lua/5.1/?/init.lua;/nix/store/kqfhcx0z02ylx38af3maj8ddfsff42l0-luajit-2.1.0-beta3/lib/lua/5.1/?/init.lua;/nix/store/kqfhcx0z02ylx38af3maj8ddfsff42l0-luajit-2.1.0-beta3/share/luajit-2.1.0-beta3/?.lua
```

It works like before. Great work @Shados
