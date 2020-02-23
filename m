From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 23 Feb 2020 03:36:31 +0000
Message-ID: <80528.rc382960811@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382960811
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -264,36 +264,58 @@ with super;
> [...]
> +    ]
> +    # TODO: Check if that's needed on darwin
> +    ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [
> +      pkgs.fixDarwinDylibNames
> +    ]
> +    ;
> +    # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
> +    # TODO: Check if that's needed on darwin

This is still necessary. Without it the linker step explodes with a large number of `_lua_*`  symbols missing.
