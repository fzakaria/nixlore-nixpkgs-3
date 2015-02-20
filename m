From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv fails running cp if multiPkgs is empty list
Date: Fri, 20 Feb 2015 23:03:23 +0000
Message-ID: <6486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6486
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this in foo.nix
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in {
  fooEnv = pkgs.buildFHSUserEnv {
    name = "foo-env";
    targetPkgs = pkgs: with pkgs; [ ];
    multiPkgs = pkgs: with pkgs; [ ];
    runScript = "bash";
  };
}
```
I get this
```
$ nix-build -A fooEnv foo.nix 
these derivations will be built:
  /nix/store/5mfiar1w5hh9nln65llaacw92yz6y7ky-foo-env-fhs.drv
  /nix/store/rx835yrhh3y63iz5knafxn50phacdg1r-foo-env-userenv.drv
building path(s) ‘/nix/store/0ci01y1far34b2axxksva2hp505wi382-foo-env-fhs’
cp: missing destination file operand after 'lib/'
Try 'cp --help' for more information.
builder for ‘/nix/store/5mfiar1w5hh9nln65llaacw92yz6y7ky-foo-env-fhs.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/rx835yrhh3y63iz5knafxn50phacdg1r-foo-env-userenv.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rx835yrhh3y63iz5knafxn50phacdg1r-foo-env-userenv.drv’ failed
```
this error goes away if I add anything (e.g. curl) to the multiPkgs list

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6486
