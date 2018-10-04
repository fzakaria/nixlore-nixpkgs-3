From: "RCHG" <RCHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell package hnetcdf problem to install
Date: Thu, 04 Oct 2018 17:43:39 +0000
Message-ID: <47876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47876
X-GitHub-Login: RCHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am a beginner on nixos and haskell. To learn both, I have tried to install the haskell package hnetcdf in nixos (via configuration.nix) but also with:

> nix-env -f "<nixpkgs>" -iA haskellPackages.hnetcdf

and neither seems to work for me

### Steps to reproduce

>  nix-env -f "<nixpkgs>" -iA haskellPackages.hnetcdf
```
[...]
Configuring hnetcdf-0.4.0.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
HUnit >=1.2.5.2 && <1.4,
QuickCheck >=2.8.1 && <2.9,
either ==4.4.*,
errors >=2.0 && <2.2,
vector >=0.10.9 && <0.12
builder for '/nix/store/jsx2cpf07f8iilmbs88k86a5glxhzkhs-hnetcdf-0.4.0.0.drv' failed with exit code 1
error: build of '/nix/store/jsx2cpf07f8iilmbs88k86a5glxhzkhs-hnetcdf-0.4.0.0.drv' failed

```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 18.03.133224.5f59ab7d4e0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ramiro): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47876
