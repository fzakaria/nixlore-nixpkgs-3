From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo: add doc to ghc wrapper
Date: Fri, 07 Feb 2020 17:40:22 +0000
Message-ID: <77523.rc376518436@nixpkgs.nixlore.dev>
In-Reply-To: <77523.rc368105541@nixpkgs.nixlore.dev>
References: <77523@nixpkgs.nixlore.dev> <77523.rc368105541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77523#discussion_r376518436
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -57,6 +57,8 @@ symlinkJoin {
>    # as a dedicated drv attribute, like `compiler-name`
>    name = ghc.name + "-with-packages";
>    paths = paths ++ [ghc];
> +  extraOutputsToInstall = ["doc"];
> +  allowCollisions = true;

I'm not sure how to avoid the regression then. The two packages given in the revert (cabal-plan & aeson), depend on two different versions of uuid-types:
```
$ nix-store -qR $(nix-build '<nixpkgs>' -A haskellPackages.cabal-plan) | grep uuid-types
/nix/store/vs6xvan33d5jmhaybwkddmdfljigm050-uuid-types-1.0.3-doc
/nix/store/pv27lwjz900idmyrf0hykhfr95a2yk44-uuid-types-1.0.3
$ nix-store -qR $(nix-build '<nixpkgs>' -A haskellPackages.aeson) | grep uuid-types
/nix/store/s9babnwzfpq4vj02p20070pxfc6zpilx-uuid-types-1.0.3-doc
/nix/store/ciqb2va7qbhzb0b0s5ak289pnks3bfvd-uuid-types-1.0.3
```
We could just add `map (lib.getOutput "doc")` to the symlinkJoin, if that seems better.
