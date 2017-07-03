From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages uses dependencies from wrong package set
Date: Mon, 03 Jul 2017 10:22:00 +0000
Message-ID: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use the emacs package `counsel-projectile` from `emacs.melpaPackages` it
includes the dependency `counsel` from `emacs.melpaStablePackages`.

Here's my minimal exampel:

*emacs1.nix*
```nix
{ system ? builtins.currentSystem }:

let
  pkgs = import <nixpkgs> { inherit system; };
  emacsWithPackages = with pkgs; (emacsPackagesNgGen emacs).emacsWithPackages;
in
  emacsWithPackages (epkgs: (with epkgs.melpaPackages; [
    counsel-projectile
  ]))
```
After building with `nix-build emacs1.nix`, starting it with `result/bin/emacs -Q`
and running `package-initialize` inside the started emacs I show the version of
`counsel` and get the following result: **counsel-0.8.0**.

That is the wrong version of `counsel`, it should be **counsel-20170219.2346**.

If I only install `counsel` in my wrapped emacs:

*emacs2.nix*
```nix
{ system ? builtins.currentSystem }:

let
  pkgs = import <nixpkgs> { inherit system; };
  emacsWithPackages = with pkgs; (emacsPackagesNgGen emacs).emacsWithPackages;
in
  emacsWithPackages (epkgs: (with epkgs.melpaPackages; [
    counsel
  ]))
```
After building with `nix-build emacs2.nix`, starting it with `result/bin/emacs -Q`
and running `package-initialize` inside the started emacs I show the version of
`counsel` and get the following result: **counsel-20170219.2346**.

So there is something that goes wrong when `counsel` is installed as a
dependency of `counsel-projectile`. It seems the it is using `counsel` from
`melpa-stable-generated.nix` and not `melpa-generated.nix`.

## My environment
```sh
$ nixos-version
17.03.1458.057f89b934 (Gorilla)
$ nix-env --version
nix-env (Nix) 1.11.11
```
## Additional information

Here's how `counsel` is defined in [melpa-generated.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/release-17.03/pkgs/applications/editors/emacs-modes/melpa-generated.nix):
```nix
    counsel = callPackage ({ emacs, fetchFromGitHub, fetchurl, lib, melpaBuild, swiper }:
    melpaBuild {
        pname = "counsel";
        version = "20170219.2346";
        src = fetchFromGitHub {
          owner = "abo-abo";
          repo = "swiper";
          rev = "950545ba0e0bde6b4662aa769f60ac3c768ffeb2";
          sha256 = "0mq1id9xv4rn13y95n98pyywgrll2yb69v1cqacq8rq7my08awsq";
        };
        recipeFile = fetchurl {
          url = "https://raw.githubusercontent.com/milkypostman/melpa/06c50f32b8d603db0d70e77907e36862cd66b811/recipes/counsel";
          sha256 = "0y8cb2q4mqvzan5n8ws5pjpm7bkjcghg5q19mzc3gqrq9vrvyzi6";
          name = "counsel";
        };
        packageRequires = [ emacs swiper ];
        meta = {
          homepage = "https://melpa.org/#/counsel";
          license = lib.licenses.free;
        };
      }) {};
```
Here's how `counsel` is defined in [melpa-stable-generated.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/release-17.03/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix):
```nix
    counsel = callPackage ({ emacs, fetchFromGitHub, fetchurl, lib, melpaBuild, swiper }:
    melpaBuild {
        pname = "counsel";
        version = "0.8.0";
        src = fetchFromGitHub {
          owner = "abo-abo";
          repo = "swiper";
          rev = "c24a3728538dd7d11de9f141b3ad1d8e0996c330";
          sha256 = "19vfj01x7b8f7wyx7m51z00la2r7jcwzv0n06srkvcls0wm5s1h3";
        };
        recipeFile = fetchurl {
          url = "https://raw.githubusercontent.com/milkypostman/melpa/06c50f32b8d603db0d70e77907e36862cd66b811/recipes/counsel";
          sha256 = "0y8cb2q4mqvzan5n8ws5pjpm7bkjcghg5q19mzc3gqrq9vrvyzi6";
          name = "counsel";
        };
        packageRequires = [ emacs swiper ];
        meta = {
          homepage = "https://melpa.org/#/counsel";
          license = lib.licenses.free;
        };
      }) {};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27083
