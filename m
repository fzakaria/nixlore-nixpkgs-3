From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Don't ignore old overrides
Date: Thu, 27 Jun 2019 21:19:36 +0000
Message-ID: <62742.rc298374594@nixpkgs.nixlore.dev>
In-Reply-To: <62742.rc290961655@nixpkgs.nixlore.dev>
References: <62742@nixpkgs.nixlore.dev> <62742.rc290961655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62742#discussion_r298374594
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

Yeah actually you're right, this is handled already, I'll remove the ugliness here
