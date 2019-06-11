From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Don't ignore old overrides
Date: Tue, 11 Jun 2019 22:45:03 +0000
Message-ID: <62742.rc292688719@nixpkgs.nixlore.dev>
In-Reply-To: <62742.rc290961655@nixpkgs.nixlore.dev>
References: <62742@nixpkgs.nixlore.dev> <62742.rc290961655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62742#discussion_r292688719
X-GitHub-Login: infinisil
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

Not really sure, there might be some `.extend/.override/packageOverrides` whatever magic we're not seeing here, or maybe not. Unless somebody has a reason to keep this, I'll just remove this.
