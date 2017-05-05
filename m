From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 18:52:52 +0000
Message-ID: <25537.rc115065324@nixpkgs.nixlore.dev>
In-Reply-To: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115065324
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -228,6 +228,23 @@ stdenv.mkDerivation ({
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
>      done
> +  '' + (optionalString stdenv.isDarwin ''

I think we also want to skip this when building a static library/executable.
