From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 16:34:25 +0000
Message-ID: <25537.rc115038307@nixpkgs.nixlore.dev>
In-Reply-To: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115038307
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -228,6 +228,25 @@ stdenv.mkDerivation ({
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
>      done
> +
> +    if "${if stdenv.isDarwin then "true" else "false"}"; then

Nit: prefer 
```nix
'' + (stdenv.lib.optionalString stdenv.isDarwin ''
  darwin-only-command
'') + ''
  the-rest
''
```
