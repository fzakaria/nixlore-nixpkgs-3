From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Thu, 01 Feb 2018 21:11:56 +0000
Message-ID: <34404.rc165488774@nixpkgs.nixlore.dev>
In-Reply-To: <34404.rc165004238@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.rc165004238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165488774
X-GitHub-Login: deepfire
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

The `editedCabalFile` is coming from a pre-auto-trim state of the override set, but after I have promoted the package from github-overridden (where the editedCabalFile negation is necessary) to "hackaged" -- basically intermediate state, that's not intended as a final result.

Investigating now how to deal with the loops -- mainly how many instances of the problem can be dealt with `doCheck = false`..
