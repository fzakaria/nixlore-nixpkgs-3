From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Mon, 24 Jun 2019 12:00:54 +0000
Message-ID: <63569.c504979675@nixpkgs.nixlore.dev>
In-Reply-To: <63569@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#issuecomment-504979675
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @teto Luarocks has some provision for tracking "builtin" modules, and [it has `bit32`listed as a builtin for Lua 5.2 and 5.3](https://github.com/luarocks/luarocks/blob/daf7e7e5f5ede8c3a5a00e2edaf8246209712781/src/luarocks/core/cfg.lua#L489-L491), meaning it doesn't actually download/install the module for those Lua versions even if it is listed as a dependency. 

We could maybe come up with some similar mechanism in nixpkgs, perhaps by universally removing `bit32` from the inputs of Lua packages if they're being built for Lua >= 5.2?
