From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 19:45:14 +0000
Message-ID: <46453.rc218201907@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.2c4f1fd04939@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.2c4f1fd04939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218201907
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -299,12 +299,7 @@ rec {
> [...]
>    # Get all of the build inputs of a haskell package, divided by category.
> -  getBuildInputs = p:
> -    (overrideCabal p (args: {
> -      passthru = (args.passthru or {}) // {
> -        _getBuildInputs = extractBuildInputs p.compiler args;
> -      };
> -    }))._getBuildInputs;
> +  getBuildInputs = p: p.getBuildInputs;

This change very slightly changes the results of this function, namely that `setupHaskellDepends` is not in `haskellBuildInputs` anymore. It is in the derivations `nativeBuildInputs` though, and therefore included in nix-shells.
