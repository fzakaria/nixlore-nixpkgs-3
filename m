From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] ghdl: add support for llvm backend
Date: Thu, 18 Aug 2016 15:14:48 +0000
Message-ID: <17825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17825
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds support for building ghdl with the llvm backend, which enables among other things, to
have a working version for 64 bit systems.  Unfortunately it only works in 16.03, not master, since
gnat is broken there.
###### Things done

Added new attribute "ghdl_llvm" in addition to "ghdl_mcode", by introducing the argument "flavour"
to the ghdl nix expression and choosing the build flags according to the specified flavour.
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Make the existing ghdl recipe more flexible, and introduce "ghdl_llvm"
as a package in addition to "ghdl_mcode".  This seems to specifically
require llvm 3.5, though.

cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17825
base-commit: e30221857620c63ff37efb015b2142fcbca180d6
