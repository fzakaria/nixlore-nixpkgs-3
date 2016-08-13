From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rofi: 1.1.0 -> 1.2.0
Date: Sat, 13 Aug 2016 20:38:32 +0000
Message-ID: <17719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17719
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest version.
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

i3Support flag no longer needed; libX11 dependency dropped; new xcb-util-xrm dependency added. Also enabled tests.

Full changelog here: https://github.com/DaveDavenport/rofi/releases/tag/1.2.0

`xcb-util-xrm`, doesn't (yet?) have an official entry on https://xcb.freedesktop.org, so added it in a separate file.

CC @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17719
base-commit: 97e5b88d06e92b2547270b7d06959b4125e54dc7
