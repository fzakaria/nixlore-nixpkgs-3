From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: Fix build
Date: Thu, 19 Jul 2018 18:42:51 +0000
Message-ID: <43824.rc203832471@nixpkgs.nixlore.dev>
In-Reply-To: <43824.rc203831263@nixpkgs.nixlore.dev>
References: <43824@nixpkgs.nixlore.dev> <43824.rc203831263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43824#discussion_r203832471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -244,19 +244,21 @@ self: super: {
>    # base bound
>    digit = doJailbreak super.digit;
>  
> -  # https://github.com/jwiegley/hnix/issues/98 - tied to an older deriving-compat
> -  hnix = (overrideCabal super.hnix (old: {
> +  # dontCheck: Can be removed once https://github.com/haskell-nix/hnix/commit/471712f is in (5.2 probably)
> +  #   This is due to GenList having been removed from generic-random in 1.2.0.0
> +  # doJailbreak: Can be removed once https://github.com/haskell-nix/hnix/pull/329 is in (5.2 probably)

Neat! Now just needs a new hackage release and a nixpkgs lts update to remove the hacks :)
