From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: camlp5 does not work with OCaml 4.04
Date: Sun, 30 Apr 2017 20:56:12 +0000
Message-ID: <25367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25367
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell -p ocamlPackages_latest.camlp5_strict --run "camlp5 -v"
/nix/store/p0kl4lj9wk50h6d9k3683lif0gxskqk8-camlp5-6.17/bin/camlp5 not found or is not a bytecode executable file
```
But:
```
$ nix-shell -p ocamlPackages_4_03.camlp5_strict --run "camlp5 -v"
Camlp5 version 6.17 (ocaml 4.03.0)
```
And:
```
$ git clone https://github.com/camlp5/camlp5
$ cd camlp5
$ git checkout rel617
$ nix-shell '<nixpkgs>' -A ocamlPackages_latest.camlp5_strict
$ ./configure -prefix /tmp
$ make world.opt
$ make install
$ /tmp/bin/camlp5 -v
Camlp5 version 6.17 (ocaml 4.04.0)
```
From what I see [here](http://stackoverflow.com/questions/24057755/camlp4o-is-not-a-bytecode-executable-file-error-on-osx), it looks like the kind of problem one can have when executing bytecode with the wrong version of the bytecode interpreter.

## Technical details
```
$ nixos-version 
17.03beta667.6b9a2f6 (Gorilla)
```
cc @z77z @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25367
