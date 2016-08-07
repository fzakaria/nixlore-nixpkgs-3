From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some of the default fonts are nonfree, and not marked as such
Date: Sun, 07 Aug 2016 03:45:00 +0000
Message-ID: <17571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17571
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Luxi fonts, distributed as [fontbhttf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/default.nix#L262) in X.Org, are distributed under a license that does not permit redistribution with modification. For that reason, Debian and Fedora remove them from the X.Org distribution.¹ ²

These fonts are packaged in Nixpkgs as `pkgs.fontbhttf`, not marked as nonfree, and included in the default font paths.

The license meta-attribute for the font-bh-ttf attribute should be set to `licenses.unfreeRedistributable` and fontbhttf should be removed from [`nixos/modules/config/fonts/fonts.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fonts.nix#L25), [`pkgs/development/libraries/fontconfig/make-fonts-cache.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/make-fonts-cache.nix#L1), [`pkgs/development/libraries/fontconfig/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/default.nix#L1), [`pkgs/servers/x11/xquartz/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xquartz/default.nix#L63), and [`pkgs/development/libraries/fontconfig/make-fonts-conf.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fontconfig/make-fonts-conf.nix) so that NixOS installations without `allowUnfree` are not broken. (They are not necessary for any of these modules or packages and were just included as default fonts.)

1: https://packages.debian.org/wheezy/ttf-xfree86-nonfree
2: https://bugzilla.redhat.com/show_bug.cgi?id=317641

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17571
