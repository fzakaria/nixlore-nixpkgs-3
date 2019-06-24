From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.bit32: Tiny patch to fix a LuaJIT-incompatible declaration
Date: Mon, 24 Jun 2019 02:27:43 +0000
Message-ID: <63569.rc296535072@nixpkgs.nixlore.dev>
In-Reply-To: <63569.patch.4cdbc771fd42@nixpkgs.nixlore.dev>
References: <63569@nixpkgs.nixlore.dev> <63569.patch.4cdbc771fd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63569#discussion_r296535072
X-GitHub-Login: teto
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

can't we patch just for isLua51 then, like `patches = optionals isLua51 ./bit32.patch;`.
It would limit potential issues to lua51 (some damage control).
