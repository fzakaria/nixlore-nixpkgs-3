From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.qtbase: backport cmake macro fix (unbreaks FreeCAD build)
Date: Wed, 19 Feb 2020 23:57:53 +0000
Message-ID: <80579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80579
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport [fix](https://bugreports.qt.io/browse/QTBUG-81715) of `QT5_MAKE_OUTPUT_FILE` CMake macro which causes FreeCAD build failure when building with qt-5.12.7: https://hydra.nixos.org/build/113081790

It's possible use local copy of the macro in the FreeCAD package instead but I figured this might unbreak some other builds. Not sure if the high number of rebuilds is worth it - let me know what you think.

###### Motivation for this change

* ZHF: #80379 (will backport to 20.03 after this one is merged)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80579
base-commit: 64e356ac7a3dd5ac3c44858ec5598e3d0cbdfc76
