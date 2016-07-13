From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: Force sync on shutdown
Date: Wed, 13 Jul 2016 01:24:32 +0000
Message-ID: <16903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16903
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Setting sync=disabled is a cheap way to speed up ZFS, assuming you don't mind the potential rollback of a few seconds if your system crashes; unlike e.g. libeatmydata on ext4, sync=disabled does not permit reordering of writes across transaction boundaries.

Unfortunately, doing so also disables the sync command, which means you lose those same few seconds during a normal shutdown or reboot.

This patch forces ZFS to write out anything that might remain in its write buffers. For the common case, in which sync is not disabled, this can still help diagnose which pool might be slowing down a reboot.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16903
base-commit: d781bf94c1a0fadc75ea2ac2ed3534e831ec5462
