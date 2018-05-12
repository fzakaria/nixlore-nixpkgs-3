From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Sat, 12 May 2018 22:58:15 +0000
Message-ID: <40393.rc187785075@nixpkgs.nixlore.dev>
In-Reply-To: <40393.rc187767584@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.rc187767584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r187785075
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -402,6 +406,21 @@ stdenv.mkDerivation ({
>          export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
>          # TODO: is this still valid?
>          export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
> +        export LD_LIBRARY_PATH="''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}${

Err sorry that would be for the cflags link part. Maybe Cabal has an `--extra-framework-dirs`?
