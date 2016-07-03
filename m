From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libjpeg-drop: init at 9b
Date: Sun, 03 Jul 2016 02:26:50 +0000
Message-ID: <16671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16671
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These patches supplement _jpegtran_ with the _--drop_ flag that allows dropping (pasting) of blocks from one jpeg to the next without re-compression.

Note the patches are supplied by the JPEGclub.org who also maintain the Independent JPEG Group's libjpeg itself. See http://jpegclub.org http://www.ijg.org/ http://jpegclub.org/jpegtran/

Notes on different libjpeg versions and varieties:
- pkgs/development/libraries/libjpeg/default.nix is libjpeg version 8d dating back to 2012.
- pkgs/development/libraries/libjpeg/62.nix is libjpeg version 6n dating back to 2002.
- pkgs/development/libraries/libjpeg-turbo/default.nix is a fork of 8 series libjpeg with ongoing effort on performance (SMID instructions and other improvements) and correctness with respect to the older APIs.
- pkgs/development/libraries/libjpeg-drop/default.nix is a recent libjpeg version 9b dating 2016 with additional experimental drop patches.

(dates from http://www.ijg.org/files/)

Practically speaking, most of the linux ecosystem depends on libjpeg-turbo or the 8 series libjpeg APIs. For this package's purposes, the interest is in the _transjpeg_ binary which is why the package is also set to compile statically by default.

The issue on 8vs9 series is further discussed in http://www.libjpeg-turbo.org/About/Jpeg-9 .
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16671
base-commit: 0da28e9cfac412fd0f748003a5054c8928e5446f
