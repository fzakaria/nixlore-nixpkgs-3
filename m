From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Thu, 21 Feb 2019 07:41:46 +0000
Message-ID: <55703.rc258808909@nixpkgs.nixlore.dev>
In-Reply-To: <55703.rc258472378@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev> <55703.rc258472378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#discussion_r258808909
X-GitHub-Login: peti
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

Just drop the override. It's been broken for a long time and doubt anyone cares about Cabal 1.x any more.
