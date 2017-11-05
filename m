From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] subsurface: 4.6.0 -> 4.7.2
Date: Sun, 05 Nov 2017 03:44:46 +0000
Message-ID: <31267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31267
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The previous version does not build:
```
/tmp/nix-build-subsurface-4.6.0.drv-0/subsurface/desktop-widgets/plugins/facebook/facebookconnectwidget.cpp:24:0:
/tmp/nix-build-subsurface-4.6.0.drv-0/subsurface/desktop-widgets/./mainwindow.h:16:27: fatal error: ui_mainwindow.h: No such file or directory
```
`libmarble` dependency was replaced by `googlemaps`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc maintainer @mguentner

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31267
base-commit: e64dc2543458b52abcd913bad87851f5d7db435d
