From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Tue, 02 May 2017 06:52:59 +0000
Message-ID: <25398.rc114257616@nixpkgs.nixlore.dev>
In-Reply-To: <25398.patch.e73e5c884f57@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev> <25398.patch.e73e5c884f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#discussion_r114257616
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -330,6 +330,12 @@ stdenv.mkDerivation ({
>          export NIX_${ghcCommandCaps}="${ghcEnv}/bin/${ghcCommand}"
>          export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
>          export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
> +        for f in $NIX_LDFLAGS; do

`NIX_LDFLAGS` is not the right place to take this information from. That path list ought to be complied from `systemBuildInputs` instead.
