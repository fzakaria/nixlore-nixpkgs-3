From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Thu, 21 Feb 2019 07:43:05 +0000
Message-ID: <55703.rc258809188@nixpkgs.nixlore.dev>
In-Reply-To: <55703.patch.8ac68b621d2c@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.patch.8ac68b621d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r258809188
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -64,12 +65,45 @@ self: super: {
> [...]
>      hpack = self.hpack_0_31_1.override { Cabal = self.Cabal_2_4_1_0; };
> -    yaml = self.yaml_0_11_0_0;
>      hackage-security = self.hackage-security.override { Cabal = self.Cabal_2_4_1_0; };
>    };
> -  hpack_0_31_1 = super.hpack_0_31_1.override {
> -    yaml = self.yaml_0_11_0_0;
> -  };
> +  hpack_0_31_1 = self.callPackage

Same here. Why did you add that build expression into the overrides file?
