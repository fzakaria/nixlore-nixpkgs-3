From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fstar in HEAD fails to install.
Date: Sun, 26 Jun 2016 17:41:40 +0000
Message-ID: <16524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16524
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The fstar-lang package `fstar` fails to install due to exhaustion of memory (tested on a 4G RAM machine).
### Steps to reproduce
```
$ nix-env -f. -iA fstar
...
All verification conditions discharged successfully
../../bin/fstar.exe  FStar.Constructive.fst FStar.Classical.fst FStar.FunctionalExtensionality.fst FStar.Set.fsi FStar.Heap.fst FStar.ST.fst FStar.All.fst --admit_fsi FStar.Set hoare_wp.fst --max_fuel 1 --max_ifuel 1
Verifying module: FStar.Constructive
Verifying module: FStar.Classical
Verifying module: FStar.FunctionalExtensionality
Verifying module: FStar.Heap
Verifying module: FStar.ST
Verifying module: FStar.All
Verifying module: HoareWeakestPrecondition
All verification conditions discharged successfully
make[2]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/metatheory'
make -C wysteria
make[2]: Entering directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
make api
make[3]: Entering directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
make -C examples api FSTAR='../../../bin/fstar.exe '
make[4]: Entering directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria/examples'
../../../bin/fstar.exe  wysteria.fst
Verifying module: FStar.Ghost
Verifying module: FStar.FunctionalExtensionality
Verifying module: FStar.Heap
Verifying module: FStar.ST
Verifying module: FStar.All
Verifying module: FStar.List
Verifying module: FStar.List.Tot
Verifying module: FStar.Relational
Verifying module: FStar.Comp
Verifying module: FStar.RelationalState
Verifying module: FFI
Verifying i'face: Wysteria
Verifying module: Wysteria
All verification conditions discharged successfully
make[4]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria/examples'
make[3]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
make theory
make[3]: Entering directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
../../bin/fstar.exe  theory.fst

Unexpected error; please file a bug report, ideally with a minimized version of the source program that triggered the error.
Unix.Unix_error(Unix.ENOMEM, "fork", "")
Makefile:21: recipe for target 'theory' failed
make[3]: *** [theory] Error 1
make[3]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
Makefile:4: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples/wysteria'
Makefile:6: recipe for target 'all' failed
make[1]: *** [all] Error 2
make[1]: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/examples'
Makefile:241: recipe for target 'regressions' failed
make: *** [regressions] Error 2
make: Leaving directory '/tmp/nix-build-fstar-0.9.2.0.drv-0/FStar-v0.9.2.0-src/src'
builder for ‘/nix/store/3wvkcbbw6nvyy1367qi79y48is44h92r-fstar-0.9.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/3wvkcbbw6nvyy1367qi79y48is44h92r-fstar-0.9.2.0.drv’ failed
zsh: exit 100   nix-env -f. -iA fstar
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
| nixos-version 
16.03.909.f199be0 (Emu)
```
- Nix version: (run `nix-env --version`)
```
| nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
| nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.909.f199be0"
| nix-instantiate --eval . -A lib.nixpkgsVersion
"16.09pre-git"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16524
