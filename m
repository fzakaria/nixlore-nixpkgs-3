From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Fri, 19 Oct 2018 17:28:50 +0000
Message-ID: <37442.c431438025@nixpkgs.nixlore.dev>
In-Reply-To: <37442@nixpkgs.nixlore.dev>
References: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442#issuecomment-431438025
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting this on 18.09:
```
$ nix-env -iA nixos.haskellPackages.postgrest 
installing 'postgrest-5.1.0'
these derivations will be built:
  /nix/store/30bydshlqysy97mr6zhzp4527gjk9a39-critbit-0.2.0.0.drv
  /nix/store/2yvylv19lkl6vly1fz37w9lzddy50f6n-configurator-ng-0.0.0.1.drv
  /nix/store/v0amwa74kymw74x4q7vka7wh2cya8a7n-hasql-1.3.0.3.drv
  /nix/store/97fgv05ghisw63z2qj56mp0knv0m6gf9-hasql-pool-0.5.drv
  /nix/store/d439p7cjyg31r1v8j5kz7cpnf5l53y7h-hasql-transaction-0.7.drv
  /nix/store/l7pvdzj3rvajsxzzdkyrv5drnjf2z4sz-Ranged-sets-0.3.0.drv
  /nix/store/691m6m16d6fvbwrgbd8zq4wnrqll03zj-postgrest-5.1.0.drv
[...]
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.lhs:3:10 in main:Main
Setup: Encountered missing dependencies:
base >=4 && <4.11

builder for '/nix/store/30bydshlqysy97mr6zhzp4527gjk9a39-critbit-0.2.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/2yvylv19lkl6vly1fz37w9lzddy50f6n-configurator-ng-0.0.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/691m6m16d6fvbwrgbd8zq4wnrqll03zj-postgrest-5.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/691m6m16d6fvbwrgbd8zq4wnrqll03zj-postgrest-5.1.0.drv' failed
```
Attempted the pinned solution by @brainrape but getting:
```
Configuring postgrest-0.4.3.0...
Setup: Encountered missing dependencies:
protolude >=0.2
```
