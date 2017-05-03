From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Wed, 03 May 2017 10:54:06 +0000
Message-ID: <25398.rc114517510@nixpkgs.nixlore.dev>
In-Reply-To: <25398.patch.e73e5c884f57@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev> <25398.patch.e73e5c884f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#discussion_r114517510
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -330,6 +331,9 @@ stdenv.mkDerivation ({
>          export NIX_${ghcCommandCaps}="${ghcEnv}/bin/${ghcCommand}"
>          export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
>          export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
> +        export LD_LIBRARY_PATH="''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}${
> +          concatStringsSep ":" (map (x: x + "/lib") (filter isDerivation systemBuildInputs))

1. Nixpkgs has a helper function `makeLibraryPath` that does pretty much what this code does, so it should probably be preferred.

2. Why do you filter on `isDerivation`? `systemBuildInputs` is not supposed to contain anything but derivations, so this seems unnecessary (and misleading to readers of the code).
