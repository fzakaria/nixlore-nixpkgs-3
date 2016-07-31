From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] startkde: default to breeze instead of plastik on a fresh login
Date: Sun, 31 Jul 2016 15:24:44 +0000
Message-ID: <17404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17404
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1) If a user hasn't chosen window decorations, use Breeze instead of plastik.

2) A minor fix is also included for the default splash theme, which was previously invalid (Breeze vs org.kde.breeze.desktop) but as ksplash would simply fall back to the default theme provided in the look and feel package breeze would still be chosen. 

This partially fixes #17009.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17404
base-commit: 0d259f841b560acc1c5a2c9cbbd38614019bdba8
