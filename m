From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 18:34:08 +0000
Message-ID: <46453.rc218179859@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218162741@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218162741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218179859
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

The problem with the former is that `shellFor` doesn't work with a "raw" derivation, because it depends on `.overrideCabal` being available, which is only added with `callPackage`.

I'll test if this really breaks it.
