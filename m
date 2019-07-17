From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocksdb: Remove gflags dependency
Date: Wed, 17 Jul 2019 13:28:08 +0000
Message-ID: <64987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64987
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GFlags are only used for the tools, which are not installed in any case.

According to the rocksdb docs 
 https://github.com/facebook/rocksdb/blob/master/INSTALL.md :

> gflags - a library that handles command line flags processing. You can compile rocksdb library even if you don't have gflags installed.


Additionally, on master, the file `/nix/store/nrxnwbsk869v48h868h858mx0b5sk87g-rocksdb-6.1.2/lib/cmake/rocksdb/RocksDBTargets.cmake` refers to a library `gflags_shared` (without specifying a full path), which causes errors when trying to use `rocksdb` through cmake

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
Not applicable: no binaries
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64987
base-commit: 967b8422d7ae9b29a54ccb07490490d4df017322
