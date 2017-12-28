From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: setupCompilerEnvironmentPhase doesn't recognize internal libraries
Date: Thu, 28 Dec 2017 22:30:06 +0000
Message-ID: <33149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33149
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`haddock-api` fails to build due to a missing dependency `haddock-library ==1.4.4.*`

### Steps to reproduce
```
git clone git://github.com/NixOS/nixpkgs.git && cd nixpkgs
nix-build -A haskellPackages.haddock-api
```
The same thing happens using the `nixos-unstable` channel.

## Technical details
Here's a bit of the build output
```
Configuring haddock-api-2.18.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.lhs:3:10 in main:Main
Setup: Encountered missing dependencies:
haddock-library ==1.4.4.*
builder for ‘/nix/store/drfsrikcl2p212iwgipsjglvm5b6r4as-haddock-api-2.18.1.drv’ failed with exit code 1
error: build of ‘/nix/store/drfsrikcl2p212iwgipsjglvm5b6r4as-haddock-api-2.18.1.drv’ failed
```

I've tried adding my own expression for `haddock-library_1_4_4` taken from `Cabal` and it builds just fine, but it gets ignored when building `haddock-api` (could be a separate issue on my part though).

_Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results._
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/qxh4z54pcy7cr5dhq8c059zh571s70ri-nix-info
fetching path ‘/nix/store/qxh4z54pcy7cr5dhq8c059zh571s70ri-nix-info’...

*** Downloading ‘https://cache.nixos.org/nar/054fgr1zk7qlm19s6z182ag95mr97l2r48x4y4jj5fl828901bni.nar.xz’ to ‘/nix/store/qxh4z54pcy7cr5dhq8c059zh571s70ri-nix-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1644  100  1644    0     0   7008      0 --:--:-- --:--:-- --:--:--  7116

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.8-1-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(rihards): `"nixpkgs-18.03pre123609.93829f1b031"`
 - nixpkgs: `/home/rihards/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33149
