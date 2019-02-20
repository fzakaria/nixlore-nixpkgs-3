From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Wed, 20 Feb 2019 16:52:24 +0000
Message-ID: <55703.rc258577269@nixpkgs.nixlore.dev>
In-Reply-To: <55703.rc258472378@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.rc258472378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r258577269
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -43,9 +44,35 @@ self: super: {
>    text = self.text_1_2_3_1;
> 
>    # Make sure we can still build Cabal 1.x.
> -  Cabal_1_24_2_0 = overrideCabal super.Cabal_1_24_2_0 (drv: {
> -    prePatch = "sed -i -e 's/process.*< 1.5,/process,/g' Cabal.cabal";
> -  });
> +  Cabal_1_24_2_0 = self.callPackage

@peti `super.Cabal_1_24_2_0` is not a thing anymore (I guess it was in hackage_packages sometime ago, but not now). Without this change `nix-env -qaP haskell.packages.ghc822` fails. 

I'd simply remove this derivation, but
1. the comment above says "# Make sure we can still build Cabal 1.x." 🤷‍♂️ 
2. removing this derivation is a breaking change _if_ someone depends on it and\or cares.

So, I fixed this `super.Cabal_1_24_2_0` issue and adjusted `prePatch` section so that Cabal successfully builds.

Does this answer your question?

P.S. If no one cares about `pkgname_{version}` derivations in ghc_8.x configurations, I can just remove them.
