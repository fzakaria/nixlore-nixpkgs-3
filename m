From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 05 May 2020 16:58:09 +0000
Message-ID: <86699.rc420263416@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc419376724@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc419376724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r420263416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -15,6 +15,17 @@ with haskellLib;
> [...]
> +  # 'nix-prefetch-git https://github.com/NixOS/cabal2nix > pkgs/development/haskell-modules/cabal2nix-latest.json'.
> +  cabal2nix-latest = let
> +    pin = pkgs.lib.importJSON ./cabal2nix-latest.json;
> +  in
> +    overrideCabal self.cabal2nix (old: {
> +      version = pkgs.lib.strings.sanitizeDerivationName pin.date;
> +      src = pkgs.fetchgit (pkgs.lib.getAttrs [ "url" "rev" "sha256" ] pin);
> +    });

You're absolutely right, I now understand better how hackage2nix works. Definitely not just a nitpick, this was plain wrong.
The update script now uses cabal2nix itself to create a new version.
