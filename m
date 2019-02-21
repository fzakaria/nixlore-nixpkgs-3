From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generics-sop doesn't build on ghc86
Date: Thu, 21 Feb 2019 10:18:39 +0000
Message-ID: <56142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56142
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

### Steps to reproduce
```
nix-repl> :b haskell.packages.ghc862.g
Display all 681 possibilities? (y or n)
nix-repl> :b haskell.packages.ghc862.generics-sop
builder for '/nix/store/fx9lmafr3p6kwfzzp0y7fvqqzfpqx80r-generics-sop-0.3.2.0.drv' failed with exit code 1; last 10 log lines:
    die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing dependencies:
  template-haskell >=2.8 && <2.14
[0 built (1 failed)]
error: build of '/nix/store/fx9lmafr3p6kwfzzp0y7fvqqzfpqx80r-generics-sop-0.3.2.0.drv' failed
```
## Technical details
```
[arian@t430s:~]$ nix-info  -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.94, NixOS, 18.09.1974.50f41ea2fcf (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1974.50f41ea2fcf"`
 - channels(arian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56142
