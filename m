From: "MJWcodr" <MJWcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gensim: gensim-4.3.3 not supported for interpreter python3.13
Date: Sat, 26 Jul 2025 11:13:24 +0000
Message-ID: <428573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428573
X-GitHub-Login: MJWcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`nix develop` throws error:
```
error: gensim-4.3.3 not supported for interpreter python3.13
```
### Steps to reproduce

Create a flake.nix containing `python3Packages.gensim` in the buildInputs and run `nix develop`

example:
```
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShells.default =
          pkgs.mkShell { 
            buildInputs = with pkgs; [ 
							python313Packages.gensim
              ]; 
            };
      });
}
```
### Expected behaviour

should open a shell with gensim installed

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nix-shell'
         whose name attribute is located at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'nix-shell'
         at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … in the condition of the assert statement
         at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:11:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |           ^
          463|         ) { } drv

       … while calling the 'throw' builtin
         at /nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:14:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          463|         ) { } drv

       error: gensim-4.3.3 not supported for interpreter python3.13
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"catppuccin, nixos"`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428573
