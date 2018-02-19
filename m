From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc 8.4: update configuration
Date: Mon, 19 Feb 2018 21:27:03 +0000
Message-ID: <35200.rc169174494@nixpkgs.nixlore.dev>
In-Reply-To: <35200.rc169172511@nixpkgs.nixlore.dev>
References: <35200@nixpkgs.nixlore.dev> <35200.rc169172511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35200#discussion_r169174494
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

What I ran to facilitate investigation:
```
nh audit --skip-baseline
Generating override cache: 63/63
Assembling overrides................................................................. done.
                  ChasingBottoms: no upstream specified
                      haskell-gi: hackage 0.21.0 obsoletes upstream fix (version 0.21.0), committed Tue Jan  9 19:38:03 MSK 2018 < release uploaded Thu, 11 Jan 2018 09:57:02 GMT
                 haskell-gi-base: hackage 0.21.0 obsoletes upstream fix (version 0.21.0), committed Tue Jan  9 19:38:03 MSK 2018 < release uploaded Thu, 11 Jan 2018 09:55:04 GMT
               vector-algorithms: no upstream specified
deepfire@andromedae:~/holotype$ nh trim --skip-baseline funcmp
Generating override cache: 63/63
-( trimming in progress
TRIM funcmp>
TRIM funcmp -all>  Assembling overrides................................................................. done.
FATAL: failed to build 'funcmp', without overriding 'default'
FATAL: logs:  nh log funcmp default
CABAL-MISSING-DEPS
Setup: Encountered missing dependencies:
base >=3 && <4.11
FAILED
TRIM funcmp -jailbreak>    ## Needs bump to a versioned attribute
  ##
  ## Needed for (<>) in prelude  funcmp = super.funcmp_1_9;

Assembling overrides................................................................. done.
FATAL: failed to build 'funcmp', without overriding 'jailbreak'
FATAL: logs:  nh log funcmp jailbreak
CABAL-MISSING-DEPS
Setup: Encountered missing dependencies:
base >=3 && <4.11
FAILED
TRIM funcmp -src>  SKIPPED, explanation exists:  nh x emit_explanation src funcmp
deepfire@andromedae:~/holotype$ nh info funcmp
attribute 'funcmp':

           status: shadowed
        overrides: jailbreak src
  nixpkgs release: 1.8
 upstream release: 1.9
 override release: 1.9
             meta: src.explanation
```
What I see from the above, is that https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/development/haskell-modules/hackage-packages.nix still defines `funcmp` to be 1.8 -- which still has the problem for any default users of `funcmp` on GHC 8.4 -- even if they wouldn't have it if they used `funcmp_1_9`.
