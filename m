From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-artwork: make the standard nixos grub background default
Date: Sun, 31 Jul 2016 15:50:46 +0000
Message-ID: <17405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17405
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

2 reasons really:

1) the current desktop experience is not particular uniform - grub will show a background with the Nix logo after which sddm will then proceed to show the stock KDE background. In this first iteration, it will be the same image all the way from grub over sddm to KDE splash.

2) I am personally not a fan of the stock KDE look. The feedback on various fora indicates that 
I'm not alone in this.

The package does its work by creating modified versions of Breeze for SDDM and Plasma that has the default grub background image instead of the default KDE backgrounds. We then replace a few names, but otherwise it's same as regular breeze to avoid having to maintain a full theme.

I understand that it can be controversial due to changing a default setting (the SDDM theme), but the changes to the Plasma theme only take effect for a new user/profile.

This is the first step towards a slightly more uniform look.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17405
base-commit: ac98cc4d94aa8956866acd1776676df66d9fe8e9
