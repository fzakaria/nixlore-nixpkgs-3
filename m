From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-updates: get evaluating again
Date: Tue, 11 Feb 2020 03:01:05 +0000
Message-ID: <79789.rc377428429@nixpkgs.nixlore.dev>
In-Reply-To: <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
References: <79789@nixpkgs.nixlore.dev> <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79789#discussion_r377428429
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2498,6 +2498,7 @@ default-package-overrides:
> 
>  extra-packages:
>    - aeson < 0.8                         # newer versions don't work with GHC 7.6.x or earlier
> +  - ansi-terminal == 0.10.3             # required by cabal-plan, and policeman in ghc-8.8.x

I added this so that `haskell-updates` won't get into a non-evaluatable state because of `cabal-plan` and `policeman`'s use of `ansi-terminal`.
