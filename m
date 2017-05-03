From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Wed, 03 May 2017 12:42:04 +0000
Message-ID: <25398.rc114533615@nixpkgs.nixlore.dev>
In-Reply-To: <25398.rc114517510@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev> <25398.rc114517510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#discussion_r114533615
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

Yes, filtering for `!= null` is probably the way to go for the time being. The code that constructs those lists needs cleaning up anyway. At some point I'll tackle that task and then I'll make sure those `null` values don't show up anymore.
