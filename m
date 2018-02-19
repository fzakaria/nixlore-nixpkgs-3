From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc 8.4: update configuration
Date: Mon, 19 Feb 2018 21:14:51 +0000
Message-ID: <35200.rc169172858@nixpkgs.nixlore.dev>
In-Reply-To: <35200.rc169172511@nixpkgs.nixlore.dev>
References: <35200@nixpkgs.nixlore.dev> <35200.rc169172511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35200#discussion_r169172858
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -88,12 +88,34 @@ self: super: {
> [...]
> +
> +  funcmp = overrideCabal super.funcmp_1_9 (drv: {
> +    ## Needs bump to a versioned attribute
> +    ##
> +    ## Needed for (<>) in prelude
> +    ## Setup: Encountered missing dependencies:
> +    ## base >=3 && <4.11
> +    jailbreak       = true;

Something must have messed up in the gearbox, investigating..
