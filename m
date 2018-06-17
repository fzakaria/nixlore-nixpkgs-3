From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error using haskellPackages.shellFor with overrideAttrs
Date: Sun, 17 Jun 2018 09:50:25 +0000
Message-ID: <42125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42125
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I got an error when trying to use `hakskellPackages.shellFor` with `overrideAttrs`
```
error: attribute 'overrideAttrs' missing, at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:82:34
```
### Steps to reproduce

I need to add `requiredSystemFeatures` attribute to a Haskell package. Minimal example below:
```bash
$ cat shell.nix
let
  pkgs = import <nixpkgs> {};
  overrides = self: super: {
    text = super.text.overrideAttrs (_: {
      requiredSystemFeatures = [ "big-parallel" ];
    });
  };
  haskellPackages = pkgs.haskellPackages.override { inherit overrides; };
in haskellPackages.shellFor {
  packages = ps: [ ps.text ];
}
```
`nix-shell` gives following error:
```bash
$ nix-shell --show-trace
error: while evaluating the attribute 'buildInputs' of the derivation 'ghc-shell-for-packages' at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating 'chooseDevOutputs' at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/attrsets.nix:460:22, called from undefined position:
while evaluating 'concatMap' at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/lists.nix:102:18, called from /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:236:24:
while evaluating anonymous function at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:236:44, called from undefined position:
while evaluating anonymous function at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:231:39, called from undefined position:
while evaluating 'override' at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:78:20, called from /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:231:42:
while evaluating 'makeOverridable' at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:72:24, called from /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:78:29:
while evaluating anonymous function at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:82:28, called from /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:74:12:
attribute 'overrideAttrs' missing, at /nix/store/99kyl7gd37325j7qa9pvbgfmqvclmlfk-nixpkgs-18.03.132684.f3c913d466f/nixpkgs/lib/customisation.nix:82:34
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.13-2-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(dbushev): `"nixpkgs-18.03.132684.f3c913d466f"`
 - nixpkgs: `/home/dbushev/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42125
