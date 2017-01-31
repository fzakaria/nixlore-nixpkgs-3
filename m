From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: use cmake and move to gtk3/qt5
Date: Tue, 31 Jan 2017 14:34:05 +0000
Message-ID: <22317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22317
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A few changes:

 - autotools -> cmake. This alone brought to light a few missing required dependencies.
 - use gtk3 instead of gtk2 (the GTK UI is deprecated though)
 - use qt5 instead of qt4
 - add support for SSH
 - use .desktop files from upstream instead of creating our own manually

Ref: #18559

Cc: @aske 

During ```nox-review```, ```ostinato``` fails, but that is currently broken anyway.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22317
base-commit: 557fd03926e174e20e3f6153fc79a652cc1452d6
