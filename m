From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:30:46 +0000
Message-ID: <35581.rc173427235@nixpkgs.nixlore.dev>
In-Reply-To: <35581.rc173425078@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev> <35581.rc173425078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#discussion_r173427235
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -270,22 +299,38 @@ let
> [...]
> +    buildPhase = ''
> +      ${lua}/bin/lua build-aux/luke \
> +        package="luaposix" \
> +        version="${version}" \
> +        LUA="${lua}/bin/lua" \
> +        LUA_INCDIR="-I${lua}/include" \
> +        INST_LIBDIR="$out/lib/lua/${lua.luaversion}" \
> +        INST_LUADIR="$out/share/lua/${lua.luaversion}"

I've got this options from rocks file https://github.com/luaposix/luaposix/blob/master/luaposix-git-1.rockspec#L33
It should work without it.
