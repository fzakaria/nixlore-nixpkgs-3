From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails to build
Date: Mon, 28 Jan 2019 22:58:27 +0000
Message-ID: <22047.c458336367@nixpkgs.nixlore.dev>
In-Reply-To: <22047@nixpkgs.nixlore.dev>
References: <22047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22047#issuecomment-458336367
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing a similar error on current nixos-unstable channel
```
nix-env -iA ihaskell -f https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz 
```
...
```
Configuring gtk2hs-buildtools-0.13.4.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:6:8 in main:Main
Setup: Encountered missing dependencies:
base >=4 && <4.12

builder for '/nix/store/4776fq3wwchhb1bnpznxb5fqwbm1zp1g-gtk2hs-buildtools-0.13.4.0.drv' failed with exit code 1
```
