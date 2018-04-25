From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.base-compat-batteries: fix bad dependency
Date: Wed, 25 Apr 2018 09:35:24 +0000
Message-ID: <39456.rc183996517@nixpkgs.nixlore.dev>
In-Reply-To: <39456.patch.c8b9ac9be63c@nixpkgs.nixlore.dev>
References: <39456@nixpkgs.nixlore.dev> <39456.patch.c8b9ac9be63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39456#discussion_r183996517
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -502,4 +502,10 @@ self: super: builtins.intersectAttrs super {
>  
>    # Tests require a browser: https://github.com/ku-fpg/blank-canvas/issues/73
>    blank-canvas = dontCheck super.blank-canvas;
> +
> +  # cabal2nix generates a dependency on base-compat, which is the wrong version
> +  base-compat-batteries = overrideCabal super.base-compat-batteries (drv: {
> +    libraryHaskellDepends =
> +      with pkgs.haskellPackages; [ base base-compat_0_10_1 ];

The proper way to fix that issue is to pass the appropriate version of the package as an argument to the build expression, i.e. by using `override` or `overrideScope` (if necessary). If you look around in that file, you'll find plenty of examples how to do that.
