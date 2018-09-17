From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 18:56:04 +0000
Message-ID: <46453.rc218187198@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218162741@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218162741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218187198
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -112,7 +112,11 @@ let
> [...]
>      in ps // ps.xorg // ps.gnome2 // { inherit stdenv; } // scopeSpliced;
>    defaultScope = mkScope self;
> -  callPackage = drv: args: callPackageWithScope defaultScope drv args;
> +  callPackage = drv: args: let
> +    haskellDrv = callPackageWithScope defaultScope drv args;
> +    in haskellDrv // {
> +      env = self.shellFor { packages = p: [ haskellDrv ]; };
> +    };

Actually, how about putting the `extractBuildInputs` thing as a `generic-builder` passthru, define it in terms of that. I think that's the only thing that depends on `overrideCabal`.
