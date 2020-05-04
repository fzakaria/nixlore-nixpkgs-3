From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 04 May 2020 11:43:48 +0000
Message-ID: <86699.rc419376724@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r419376724
X-GitHub-Login: cdepillabout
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

It is kind of a nitpick, but it seems like this might not be safe?

The `master` version of `cabal2nix` might have added new dependencies that would cause this not to compile.

Alternatively, maybe you could use `callCabal2nix` in https://github.com/NixOS/nixpkgs/pull/86699/files#diff-2ddea12de3c3f1e658e6bd5145321a86R8 to build `hackage2nix`.  It should be fine to use IFD, since we don't care about Hydra.
