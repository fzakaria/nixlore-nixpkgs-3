From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beignet: init at 1.1.2
Date: Sat, 23 Apr 2016 23:23:45 +0000
Message-ID: <14942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14942
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The unit tests are disabled in the installation script since they require a user to be in "video" group. These tests can be executed afterwards from a `nix-shell -p pkgs.beignet`, see the comments in `default.nix`. The patch fixes a problem with files stemming from `clang` and `llvm` packages. The assumption in the original `CMakeLists.txt` is that the files from `clang` end up in the same directory as the files from `llvm`, what is not the case on NixOS. This motivates a new variable `CLANG_INSTALL_DIR` which is similar to `LLVM_INSTALL_DIR`. The corresponding paths are passed to `cmake` via -D arguments at configure phase. The file `intel-beignet.icd` is installed in a local directory `${beignet}/etc/OpenCL/vendors`.

The package has been tested by running all unit tests included in the source distribution on a machine with Intel Corporation 3rd Gen Core processor Graphics Controller [8086:0156].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14942
base-commit: 25c35529f428a8d6d1149e6b2b879854e342f500
