From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs does not evaluate
Date: Tue, 21 Nov 2017 02:52:08 +0000
Message-ID: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While trying to do some query on packages, I found the following:
```
  ### Evaluating the entire Nixpkgs naively will fail, make failure fast
  AAAAAASomeThingsFailToEvaluate = throw ''
    Please be informed that this pseudo-package is not the only part of
    Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
    without some special measures to handle failing packages, like those taken
    by Hydra.
  '';
```
I'm puzzled here - why's that OK for nixpkgs NOT to evaluate?

I've fixed all the places that prevented it from evaluation (not very many) and got done what I wanted. Those were not very much (less than 20 files)

There were several different kinds of failures:
- package not supported. Usually done with `package = throw ''whoops not supported'';`
- package should only be cross compiled, `assert targetPlatform != buildPlatform;`
- asserts fail before `mkDerivation`, `{ stdenv, feature, ...}: assert feature; stdenv.mkDerivaiton ...`
- asserts in passthru (however this is specific for my usecase)
- license acceptanse, `if !licenseAccepted the throw ... else assert licenseAccepted`

In all cases except cross compilation I was able to move throw/assert inside derivation, which still didn't allow build, but allowed evaluate more.

### Steps to reproduce

This should get all customizations, that are turned by default to true. For example, if you have
```
{ stdenv, someFeature ? true }: stdenv.mkDerivation ...
```
then this expression should get all such features that are enabled for each package and produce a list:
```
[ "package1.someFeature" "package2.someOtherFeature" ... ]
```
```bash
export NIXPKGS_ALLOW_INSECURE=1
export NIX_PATH=nixpkgs=$HOME/dev/nixpkgs
nix-instantiate --eval -E '(
let
    pkgs = import <nixpkgs> { config = { allowBroken = true; allowUnfree = true; }; };
    lib = pkgs.lib;
    passthrued = lib.mapAttrs (name: value: if builtins.isAttrs value then value.passthru or null else {}) pkgs;
in
    lib.concatLists (lib.mapAttrsToList (name: passthru: lib.mapAttrsToList (pname: value: name + "." + pname) (lib.filterAttrs (n: v: builtins.isBool v && v) passthru))
        (lib.filterAttrs (n: v: v != null)passthrued))
)' --strict
```
Unfortunately, this //query// breaks hard.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.53, NixOS, 18.03.pre.3fe7cdd (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5619_346aeee1`
 - nixpkgs: `/home/danbst/dev/nixpkgs` (6bacc7342aea6995a20ebdc21ca80687c679841e)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31884
