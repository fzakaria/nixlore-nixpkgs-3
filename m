From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Wed, 31 Jan 2018 10:04:09 +0000
Message-ID: <34404.rc165004238@nixpkgs.nixlore.dev>
In-Reply-To: <34404.patch.ae1e9fbf870c@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.patch.ae1e9fbf870c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165004238
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -41,4 +41,1041 @@ self: super: {
> [...]
> +
> +  # Undo the override in `configuration-common.nix`
> +  jailbreak-cabal = super.jailbreak-cabal.override { Cabal = self.Cabal; }; #pkgs.haskell.packages.ghc822.jailbreak-cabal;
> +
> +  ## On Hackage:
> +
> +  blaze-markup = overrideCabal super.blaze-markup (drv: {
> +    ## On Hackage, awaiting for import

It might be easier to use `self.blaze-markup_0_8_2_0`? The same applies to virtually all those overrides that update a package to the latest version. We *have* the latest version in Nixpkgs, and using those names has the advantage that evaluation will break every time these receive an update, which gives us a nudge to re-evaluate the situation and follow the update (or drop the overrive).
