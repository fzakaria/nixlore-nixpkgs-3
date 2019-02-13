From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Wed, 13 Feb 2019 13:31:36 +0000
Message-ID: <55703.rc256395201@nixpkgs.nixlore.dev>
In-Reply-To: <55703.patch.8ac68b621d2c@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.patch.8ac68b621d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r256395201
X-GitHub-Login: dotlambda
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

```suggestion
      sphinx = buildPackages.python3Packages.sphinx.overridePythonAttrs (oldAttrs: rec {
        version = "1.7.9";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "217a7705adcb573da5bbe1e0f5cab4fa0bd89fd9342c9159121746f593c2d5a4";
        };
      });
```
