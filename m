From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustc: 1.6.0 -> 1.7.0. Enable Darwin platform.
Date: Sat, 02 Apr 2016 21:13:23 +0000
Message-ID: <14408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14408
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Updated to Rust 1.7.0. Now rust network tests pass and do not fail on Darwin.

@copumpkin @pikajude nix-build option with sandbox enabled fails for me. Could you help debug me those as I don't have enough expertise in Darwin things.

```
$ nix-build --option build-use-chroot relaxed -A rustc
these derivations will be built:
  /nix/store/pids5n5s8hvixms06fcsj4sfz1rrhazg-rustc-1.7.0.drv
building path(s) ‘/nix/store/hp4v5c5xlkb4gvpnrd5dcpanixsgf4mz-rustc-1.7.0-doc’, ‘/nix/store/nq046bklqhgjm7zp01smbdxvcb2kzzbz-rustc-1.7.0’
killing process 7334
killing process 7334: Operation not permitted
error: while setting up the build environment: changing into ‘/private/var/folders/j7/4_0kh_7n6574vdxv_q0b4_1h0000gn/T/nix-build-rustc-1.7.0.drv-0’: No such file or directory
```

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14408
base-commit: c2d9c35ebd17266ad68471442c1c14eeed41fb33
