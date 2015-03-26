From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell NG GHCjs attribute 'version' missing
Date: Thu, 26 Mar 2015 16:27:05 +0000
Message-ID: <7005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7005
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider the following `shell.nix`
``` nix
let
  pkgs = import <nixpkgs> {};
  hEnv = pkgs.haskell-ng.packages.ghc7101.ghcWithPackages (p: with p; [
    async attoparsec case-insensitive fgl haskell-src
  ]);
in
  pkgs.myEnvFun {
    name = "my-haskell-project";
    buildInputs = with pkgs; [
        hEnv
      ];
    }
```
It appears to work fine if I call `nix-shell` in a directory containing this file. However, if we update the third line to read
```
  hEnv = pkgs.haskell-ng.packages.ghcjs.ghcWithPackages (p: with p; [
```
and thus to target GHCjs then `nix-shell --show-trace` fails with the following message
```
$ nix-shell --show-trace                                                                                               [12:26:32]
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘env-my-haskell-project’ at "/Users/tel/src/nixpkgs/pkgs/misc/my-env/default.nix":71:3:
while evaluating ‘ghcWithPackages’ at "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":57:27, called from "/Users/tel/tmp/zippppc/shell.nix":3:10:
while evaluating ‘callPackage’ at "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":50:26, called from "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":57:33:
while evaluating ‘callPackageWithScope’ at "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":45:42, called from "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":50:32:
while evaluating ‘callPackageWith’ at "/Users/tel/src/nixpkgs/lib/customisation.nix":104:35, called from "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/default.nix":45:49:
while evaluating ‘makeOverridable’ at "/Users/tel/src/nixpkgs/lib/customisation.nix":56:24, called from "/Users/tel/src/nixpkgs/lib/customisation.nix":106:5:
while evaluating anonymous function at "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix":1:1, called from "/Users/tel/src/nixpkgs/lib/customisation.nix":58:12:
while evaluating ‘versionOlder’ at "/Users/tel/src/nixpkgs/lib/strings.nix":184:22, called from "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix":4:8:
attribute ‘version’ missing, at "/Users/tel/src/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix":4:39
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7005
