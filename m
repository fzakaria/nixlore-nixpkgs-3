From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 23 Feb 2020 11:32:33 +0000
Message-ID: <80528.rc382995726@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc382960811@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc382960811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382995726
X-GitHub-Login: doronbehar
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

Fixed in `139c3cdf820c06057fabb75a8c6c640d1dee082e`.
