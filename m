From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Wed, 13 Feb 2019 15:18:24 +0000
Message-ID: <55703.rc256441585@nixpkgs.nixlore.dev>
In-Reply-To: <55703.rc256395201@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.rc256395201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r256441585
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -55,7 +55,7 @@ in {
>      };
>      ghc844 = callPackage ../development/compilers/ghc/8.4.4.nix {
>        bootPkgs = packages.ghc822Binary;
> -      inherit (buildPackages.python3Packages) sphinx;
> +      sphinx = buildPackages.python3Packages.sphinx_1_7_9;

@dotlambda oh, that's cool! I'll remove sphinx/1.7.9.nix and apply your suggestion.
