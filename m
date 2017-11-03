From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell installs wrong/old version of haskellPackages.containers by default
Date: Fri, 03 Nov 2017 23:54:48 +0000
Message-ID: <31214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31214
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a Haskell project containing a dependency (https://hackage.haskell.org/package/disjoint-containers) which requires containers >= 0.5.10.2 && < 6.
When I run nix-shell, I get the following error:
```bash
Configuring disjoint-containers-0.2.0...
Setup: Encountered missing dependencies:
containers >=0.5.10 && <0.6
builder for ‘/nix/store/vgpbbqmpdpn0nf33smv15k4p3bn25rdv-disjoint-containers-0.2.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/268m9wqlfan3f2z36j74a60kp0rhc574-ghc-8.0.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/268m9wqlfan3f2z36j74a60kp0rhc574-ghc-8.0.2-with-packages.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
I removed the dependency on disjoint-containers and ran nix-shell again (which succeeds), and ran the following:
```bash
$ ghc-pkg list 
```
The output of which contains the version of containers:
```bash
containers-0.5.7.1
```
which of course is not in the range required by disjoint-containers.

Naturally I tried to jailbreak containers by running the following:
```bash
$ cabal2nix cabal://containers-0.5.10.2 > containers.nix
```
and doing the normal jailbreak in my application's default.nix.
However, after running nix-shell --show-trace, this introduces the following infinite recursion error:
```bash
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘interactive-network-graphing-0.2.0.0-environment’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘getOutput’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/stdenv/generic/make-derivation.nix:60:15, called from undefined position:
while evaluating ‘ghcWithPackages’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:164:23, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/generic-builder.nix:168:12:
while evaluating ‘withPackages’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:98:18, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:164:35:
while evaluating ‘callPackage’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:96:22, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:98:28:
while evaluating ‘callPackageWithScope’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:69:37, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:96:28:
while evaluating ‘makeOverridable’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/customisation.nix:72:24, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:92:8:
while evaluating ‘drvScope’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:82:18, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/customisation.nix:74:12:
while evaluating anonymous function at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/make-package-set.nix:82:27:
while evaluating ‘closePropagation’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:228:22, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/with-packages-wrapper.nix:46:57:
while evaluating ‘uniqList’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:159:14, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:228:29:
while evaluating ‘go’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:160:18, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:166:8:
while evaluating ‘innerClosePropagation’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:211:32, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:228:52:
while evaluating ‘innerClosePropagation’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:211:32, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:219:21:
while evaluating ‘uniqList’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:159:14, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:221:24:
while evaluating ‘go’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:160:18, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/deprecated.nix:166:8:
while evaluating the attribute ‘propagatedBuildInputs’ of the derivation ‘attoparsec-0.13.1.0’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘setupCompilerEnvironmentPhase’ of the derivation ‘containers-0.5.10.2’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘optionalString’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/lib/strings.nix:138:26, called from /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/development/haskell-modules/generic-builder.nix:216:7:
while evaluating the attribute ‘buildInputs’ of the derivation ‘hscolour-1.24.1’ at /nix/store/5ixbx59nm70kgb2dcwqlndaxvwwy1r4h-nixos-18.03pre116432.263185aa68/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
infinite recursion encountered, at undefined position
```
I have also run nix-shell --pure, with no change in output.

### Steps to reproduce

It's easier to reproduce this by just doing the following:
```bash
$ nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [pkgs.containers])"
$ ghc-pkg list
```
and verifying that the version of containers is not the most current.

## Technical details

* System: NixOS 18.03pre116432.263185aa68 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre116432.263185aa68"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31214
