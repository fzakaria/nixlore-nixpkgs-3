From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Thu, 21 Feb 2019 12:00:47 +0000
Message-ID: <55703.rc258897500@nixpkgs.nixlore.dev>
In-Reply-To: <55703.rc258809366@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.rc258809366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r258897500
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -55,7 +55,13 @@ in {
>      };
>      ghc844 = callPackage ../development/compilers/ghc/8.4.4.nix {
>        bootPkgs = packages.ghc822Binary;
> -      inherit (buildPackages.python3Packages) sphinx;
> +      sphinx = buildPackages.python3Packages.sphinx.overridePythonAttrs (oldAttrs: rec {

Done.
