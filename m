From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Don't ignore old overrides
Date: Wed, 05 Jun 2019 22:34:37 +0000
Message-ID: <62742.rc290961655@nixpkgs.nixlore.dev>
In-Reply-To: <62742.patch.8ac6e24571bd@nixpkgs.nixlore.dev>
References: <62742@nixpkgs.nixlore.dev> <62742.patch.8ac6e24571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62742#discussion_r290961655
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7491,9 +7491,9 @@ in
>  
>    haskell = callPackage ./haskell-packages.nix { };
>  
> -  haskellPackages = dontRecurseIntoAttrs (haskell.packages.ghc865.override {
> -    overrides = haskell.packageOverrides;
> -  });
> +  haskellPackages = dontRecurseIntoAttrs (haskell.packages.ghc865.override (old: {
> +    overrides = lib.composeExtensions (old.overrides or (self: super: {})) haskell.packageOverrides;

Is haskell.packageOverrides even necessary here? ghc865 should pick it up from:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/haskell-packages.nix#L24
