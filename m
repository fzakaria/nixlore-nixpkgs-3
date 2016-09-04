From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Digikam 5.1
Date: Sun, 04 Sep 2016 20:31:59 +0000
Message-ID: <18303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18303
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR introduces `digikam-5.1.0`, the latest release, as `pkgs.digikam5`. I decided to keep our old version `kde4.digikam`, `digikam-4.12.0` as my newer package doesn't come with all optional features enabled yet. It's not in `kde5` either, as the digikam developers are trying to decouple it from KDE completly. 

I'm opening a PR to discuss if we should remove the old `kde4` version and see if I made any mistakes while packaging a `kde5` application. 

Also note that there are various (external) binaries not-yet in the closure, so for example stitching panoramas or merging bracketed image-sets require you to manually choose the path to one of the supported tools. I'll tackle this soon.

Fixes https://github.com/NixOS/nixpkgs/issues/17552

Feedback welcome!
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/18303
base-commit: 8ef2ed478ee1a1c2ed29936a79c87dc1e0c44708
