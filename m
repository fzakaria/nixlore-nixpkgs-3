From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 18:52:44 +0000
Message-ID: <46453.rc218185781@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218162741@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218162741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218185781
X-GitHub-Login: ElvishJerricco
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

@Infinisil Actually, I dunno if there's a way to fix this at all. We always want to refer to the final version of the derivation. But `overrideCabal` doesn't give you that. So even if we manage to preserve `env` via `overrideCabal`, it'll be the wrong `env` as soon as anyone does `overrideCabal` again; i.e. if they add a dependency, it won't be added to `env`.
