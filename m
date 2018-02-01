From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Thu, 01 Feb 2018 19:21:01 +0000
Message-ID: <34404.rc165460163@nixpkgs.nixlore.dev>
In-Reply-To: <34404.rc165004238@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.rc165004238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165460163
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

The `hspec` packages are tricky because some of their dependencies depend on `hspec` for testing --- which causes infinite loops. The easiest way to avoid that issue is to disable the check phase of those packages, like I did in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix#L46.

A better albeit more involved solution is to figure out which package is causing the recursion and to pass a dont-check-variant of that particular package to `hspec` during testing, like we do at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L51-L52. We have those overrides for the default versions, but apparently we don't have them for the latest versions, which makes sense, I guess.

BTW, I'm wondering why you set 

    editedCabalFile = null;

in your override. That doesn't seem necessary to me?
