From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: substitute() can overwrite existing files in store if Nix is ran without sandboxing
Date: Sun, 12 Nov 2017 01:22:46 +0000
Message-ID: <31547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31547
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

substitute() function from stdenv will do ```chown +w``` on the output file even if it is in the store already
https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L526
This may be a problem on a non-NixOS Linux and macOS where the store is only protected by UNIX permissions.

To fix this one could check if the ```$output``` path belongs to the store and doesn't belong to any of the generated outputs. I don't know any easy way to do that, though.

### Steps to reproduce
```nix
with import <nixpkgs> {};

let
  f = builtins.toFile "a" "foo";
in
  stdenv.mkDerivation {
    name = "test";
    src = f;
    unpackPhase = ''
      ln -s $src $(stripHash $src)
    '';
    buildPhase = ''
      echo "a has $(cat a)"
      substituteInPlace a --replace "foo" "bar"
      echo "a has $(cat a)"
      false
    '';
  }
```
```
# nix-build test.nix
these derivations will be built:
  /nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv
building path(s) ‘/nix/store/qa7932c1arsx0gg4qy7jqgfk4kxfvz3k-test’
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
a has foo
a has bar
builder for ‘/nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv’ failed with exit code 1
error: build of ‘/nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv’ failed
# nix-build test.nix
these derivations will be built:
  /nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv
building path(s) ‘/nix/store/qa7932c1arsx0gg4qy7jqgfk4kxfvz3k-test’
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
a has bar <------------------ SHOULD SAY "foo" HERE
a has bar
builder for ‘/nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv’ failed with exit code 1
error: build of ‘/nix/store/fklz3s497l68vqa81qbd21abasihl5gd-test.drv’ failed
```
## Technical details

* System: macOS, Linux
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre-git
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31547
