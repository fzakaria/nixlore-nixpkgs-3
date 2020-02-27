From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Spock marked as broken
Date: Thu, 27 Feb 2020 21:09:29 +0000
Message-ID: <81205.c592177872@nixpkgs.nixlore.dev>
In-Reply-To: <81205@nixpkgs.nixlore.dev>
References: <81205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81205#issuecomment-592177872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can bypass the _evaluation_ check
```bash
env NIXPKGS_ALLOW_BROKEN=1 some-nix-command
```
but the thing is there for you to avoid having to build and fail:
```
builder for '/nix/store/55x59089ncp5iyjcaagj374zhgv964wr-superbuffer-0.3.1.1.drv' failed with exit code 1; last 10 log lines:
    die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing dependencies:
  QuickCheck <2.13
cannot build derivation '/nix/store/dpkyr1bkr4wb3rrpd0v98j0ahvjjc3bl-Spock-core-0.13.0.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/nl5nlj0213qppkh2gjifg8wc95dzskfb-stm-hamt-1.2.0.4.drv' failed with exit code 1; last 10 log lines:
    die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing dependencies:
  primitive ==0.7.*, primitive-extras ==0.8.*
cannot build derivation '/nix/store/36xa374nnj5nq1c7lwas7jwddmfnlv2q-stm-containers-1.1.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lk1sy9c6dm2g5akq4g2m26wm6whj704y-Spock-0.13.0.0.drv': 2 dependencies couldn't be built
```
