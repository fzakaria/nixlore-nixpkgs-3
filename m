From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Sphinx is a build-time dependency
Date: Tue, 25 Sep 2018 20:26:09 +0000
Message-ID: <47363.rc220342539@nixpkgs.nixlore.dev>
In-Reply-To: <47363.patch.21c2437cc601@nixpkgs.nixlore.dev>
References: <47363@nixpkgs.nixlore.dev> <47363.patch.21c2437cc601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47363#discussion_r220342539
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -54,13 +54,13 @@ in {
> [...]
> +      inherit (buildPackages.python27Packages) sphinx;
>        buildLlvmPackages = buildPackages.llvmPackages_37;
>        llvmPackages = pkgs.llvmPackages_37;
>      };
>      ghc822 = callPackage ../development/compilers/ghc/8.2.2.nix {
>        bootPkgs = packages.ghc821Binary;
> -      sphinx = pkgs.python3Packages.sphinx;
> +      inherit (buildPackages.python27Packages) sphinx;

Any reason for the python3 -> python2 change?
