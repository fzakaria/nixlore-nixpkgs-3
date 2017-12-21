From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 21 Dec 2017 20:29:28 +0000
Message-ID: <32947.rc158371415@nixpkgs.nixlore.dev>
In-Reply-To: <32947.rc158368872@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.rc158368872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r158371415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hie-packages.nix b/pkgs/development/haskell-modules/hie-packages.nix
> @@ -0,0 +1,482 @@
> [...]
> +    cabal-helper = self.cabal-helper_hie;
> +    haddock-library = self.haddock-library_1_4_4;
> +    ghc-dump-tree = self.ghc-dump-tree_hie;
> +    ghc-mod = self.ghc-mod_hie;
> +    HaRe = self.HaRe_hie;
> +in
> +  { # This isn't really hie-specific, should probably go in cabal2nix
> +    haddock-library_1_4_4 = callPackage

Just add it to the `extra-packages` section in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`. Then it will appear in the main package set within a couple of days (i.e. whenever I think of merging `haskell-updates` into `master`).
