From: "darlentar" <darlentar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ber_metaocaml: fix install order.
Date: Tue, 14 Jan 2020 14:28:05 +0000
Message-ID: <77678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77678
X-GitHub-Login: darlentar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, all standard modules with compiler-libs are not included (
eg. Optcompile).

###### Motivation for this change

All modules bundled with ocaml are not includes (eg. Optcompile in compiler-libs).
```
damien@damien:/tmp/nixpkgs$ nix-shell --pure -E 'with import <nixpkgs> {}; runCommand "dummy" {buildInputs=[pkgs.ber_metaocaml];} ""'  -I nixpkgs=.
[nix-shell:/tmp/nixpkgs]$ ocaml -I +compiler-libs
        OCaml version 4.07.1

# open Optcompile;;
Error: Unbound module Optcompile
#

```
###### Things done

Move install phase after building phase.
Now we have:
```
damien@damien:/tmp/nixpkgs$ nix-shell --pure -E 'with import <nixpkgs> {}; runCommand "dummy" {buildInputs=[pkgs.ber_metaocaml];} ""'  -I nixpkgs=.
[nix-shell:/tmp/nixpkgs]$ ocaml -I +compiler-libs
        OCaml version 4.07.1

# open Optcompile;;
# 
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77678
base-commit: 65492f7540165ea312d84bbf6e58f99af8a4c7af
