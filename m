From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: halive is broken
Date: Thu, 28 Jan 2016 22:10:21 +0000
Message-ID: <12659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12659
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:  latest `closure-size`, shell.nix requires halive:

```
[deepfire@andromedae:~/src/mood]$ nix-shell --pure --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘interactive-mood-0.0.1-environment’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:274:7:
while evaluating ‘ghcWithPackages’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:60:27, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:123:12:
while evaluating ‘withPackages’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:49:22, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:60:39:
while evaluating ‘callPackage’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:47:26, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:49:32:
while evaluating ‘callPackageWithScope’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:41:42, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:47:32:
while evaluating ‘callPackageWith’ at /home/deepfire/src/nixpkgs/lib/customisation.nix:93:35, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:41:49:
while evaluating ‘makeOverridable’ at /home/deepfire/src/nixpkgs/lib/customisation.nix:54:24, called from /home/deepfire/src/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /home/deepfire/src/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘closePropagation’ at /home/deepfire/src/nixpkgs/lib/deprecated.nix:227:22, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:40:57:
while evaluating ‘uniqList’ at /home/deepfire/src/nixpkgs/lib/deprecated.nix:158:14, called from /home/deepfire/src/nixpkgs/lib/deprecated.nix:227:29:
while evaluating ‘go’ at /home/deepfire/src/nixpkgs/lib/deprecated.nix:159:19, called from /home/deepfire/src/nixpkgs/lib/deprecated.nix:165:8:
while evaluating ‘innerClosePropagation’ at /home/deepfire/src/nixpkgs/lib/deprecated.nix:210:33, called from /home/deepfire/src/nixpkgs/lib/deprecated.nix:227:52:
while evaluating anonymous function at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:123:30, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:60:53:
while evaluating ‘isHaskellPkg’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:107:18, called from undefined position:
while evaluating the attribute ‘halive’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/configuration-common.nix:195:3:
while evaluating the attribute ‘halive’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:88664:3:
while evaluating ‘callPackage’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:47:26, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:88664:14:
while evaluating ‘callPackageWithScope’ at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:41:42, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:47:32:
while evaluating ‘callPackageWith’ at /home/deepfire/src/nixpkgs/lib/customisation.nix:93:35, called from /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/default.nix:41:49:
while evaluating ‘makeOverridable’ at /home/deepfire/src/nixpkgs/lib/customisation.nix:54:24, called from /home/deepfire/src/nixpkgs/lib/customisation.nix:97:8:
anonymous function at /home/deepfire/src/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:88665:6 called without required argument ‘bin-package-db’, at /home/deepfire/src/nixpkgs/lib/customisation.nix:56:12
```

The relevant piece of `hackage-packages.nix`:

```
  "halive" = callPackage
    ({ mkDerivation, base, bin-package-db, containers, directory
     , filepath, foreign-store, fsnotify, ghc, ghc-paths, process
     , transformers
     }:
     mkDerivation {
       pname = "halive";
       version = "0.1.0.7";
       sha256 = "1c0e073e4769fedec470f7518fb1e20eff8d5b7a56fe8a03ec186aaf5ae71398";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [ base containers foreign-store ];
       executableHaskellDepends = [
         base bin-package-db directory filepath fsnotify ghc ghc-paths
         process transformers
       ];
       homepage = "https://github.com/lukexi/halive";
       description = "A live recompiler";
       license = stdenv.lib.licenses.bsd2;
     }) {};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12659
