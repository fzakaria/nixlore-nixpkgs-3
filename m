From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc 8.4: update configuration
Date: Tue, 20 Feb 2018 13:39:19 +0000
Message-ID: <35200.rc169319815@nixpkgs.nixlore.dev>
In-Reply-To: <35200.rc169172511@nixpkgs.nixlore.dev>
References: <35200@nixpkgs.nixlore.dev> <35200.rc169172511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35200#discussion_r169319815
X-GitHub-Login: peti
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

Well, `funcmp` does not compile on GHC 8.4.x even after the jailbreak and `funcmp_1_9` compiles fine on GHC 8.4.x without the jailbreak. Adding the jailbreak to the 1.9 version does not hurt, but it seems unnecessary to me (and it's not going to benefit users of the 1.8 version in any way either).
