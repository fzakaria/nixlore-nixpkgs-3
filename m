From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Sun, 14 Aug 2016 20:00:05 +0000
Message-ID: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NixOS needs special logic to search for kernel modules. We first want to check `/run/current-system/kernel-modules` and, if there are no modules for our kernel version there, fall back to `/run/booted-system/kernel-modules`. This way we both allow to enable new kernel packages without a reboot and make the system run consistently after a kernel update before new kernel was loaded.

Unfortunately, this logic previously has been implemented as a wrapper on top of `kmod`, namely `system.sbin.modprobe`. Therefore it was required that either it is inserted into `PATH` of an application which wants to use `modprobe` et all, or, if an application links to `libkmod` and uses it directly (or if we can't hijack `PATH`), to set `MODULE_DIR` to `/run/current-system/kernel-modules` or the other one. In this situation one can have either system consistency or ability to add new kernel packages, but not both.

This set of patches moves this logic into `kmod` itself. Therefore, we don't need `MODULE_DIR` nor `system.sbin.modprobe` at all anymore -- `kmod` and all applications using it would get all the nice things automatically.

As a side improvement, I've replaced `sbin` by `bin` in several places (this was done while I studied how `kmod` is used treewide).

As an example of nice user-side improvement, `bumblebee` now works correctly after a switch to a new kernel.
###### Things done
- [x] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17738
base-commit: 5b296a147066bfaa652b37aaa88751e1955df9c9
