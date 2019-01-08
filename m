From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.aeson fails to configure on ghc < 8.6
Date: Tue, 08 Jan 2019 04:13:36 +0000
Message-ID: <53620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53620
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.packages.ghc844.aeson` fails to configure:
```
Configuring aeson-1.4.2.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.lhs:3:10 in main:Main
Setup: Encountered missing dependencies:
contravariant >=1.4.1 && <1.6
```
This is because `contravariant` doesn't appear in `hackage-packages.nix`.
This is because it is a conditional dependency in [aeson.cabal](https://github.com/bos/aeson/blob/2532376dac5300f7b79000b2e7d7e5b4b7b3cf53/aeson.cabal#L123).

### Steps to reproduce
```
nix-build -E '(import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/e39ff06b16324025ecfe50e70b890e2286ff4338.tar.gz"; sha256 = "0zfc05bvmax4giv0kyrpiibg2h3w70420fc14db6srljkyy79ccs"; }) {}).haskell.packages.ghc844.aeson'
```
(The hash here is current nixpgks master.)
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(kel317): `"nixpkgs-19.03pre165281.7d864c6bd63"`
 - channels(root): `"nixpkgs-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53620
