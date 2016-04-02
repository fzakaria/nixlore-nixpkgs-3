From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbus nixos module: add units for systemd user session
Date: Sat, 02 Apr 2016 15:15:13 +0000
Message-ID: <14396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14396
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This patch makes dbus launch with the user session instead of leaving it up to the desktop environment launch script to run it.

It has been tested with KDE, which simply uses the running daemon instead of launching its own.

This is upstream's recommended way to run dbus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14396
base-commit: 3e23865bbef2bc965ad70d0cc1d06663948ae98c
