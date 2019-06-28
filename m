From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Fri, 28 Jun 2019 10:16:29 +0000
Message-ID: <63569.rc298538016@nixpkgs.nixlore.dev>
In-Reply-To: <63569.rc296535072@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev> <63569.rc296535072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#discussion_r298538016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -6,10 +6,12 @@ with super;
> [...]
> -    disabled = !isLua51;
> -    # Theoretically works with luajit, but it does redefine at least one Lua
> -    # 5.2 function that Luajit 2.1 provides, see:
> -    # https://github.com/LuaJIT/LuaJIT/issues/325
> +    # Small patch in order to no longer redefine a Lua 5.2 function that Luajit
> +    # 2.1 also provides, see https://github.com/LuaJIT/LuaJIT/issues/325 for
> +    # more
> +    patches = [

(Re)defining these macros is quite safe, as their exact implementation is even [documented](https://www.lua.org/manual/5.3/manual.html#luaL_newlib) (and doesn't change AFAIK).
