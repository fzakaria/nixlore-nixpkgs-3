From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Tue, 07 Apr 2020 22:21:22 +0000
Message-ID: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attempts to fix several Qt applications that crash on startup with:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
A [crude script](https://gist.github.com/mmilata/9eeb216d01a560b9c98cebf5e9eb34fb) was used to find packages that:
* are called with `libsForQt5.callPackage` from `top-level/all-packages.nix`, and
* use `stdenv.mkDerivation`, but
* are not marked as `broken` nor do they refer to `wrapQtAppsHook`, and
* have binaries that crash with the message above.

This was followed with manual steps:
* Modify package file to use `mkDerivation` from argument list instead of `stdenv`, and
* build the package and check that some sort of window appears.

###### Motivation for this change

#65399

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Ensured that relevant documentation is up to date
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

Result of `nixpkgs-review pr 84673` [1](https://github.com/Mic92/nixpkgs-review)

  3 package marked as broken and skipped:
- bonfire
  - swiften
  - swiftformat

  34 package built:
- aqemu
  - awesomebump
  - bibletime
  - bomi
  - calaos_installer
  - candle
  - caneda
  - colord-kde
  - dfasma
  - enyo-doom
  - firebird-emu
  - glogg
  - httraqt
  - iannix
  - ipe
  - kdeApplications.okteta
  - luckybackup
  - mindforger
  - mpc-qt
  - openbrf
  - phototonic
  - pro-office-calculator
  - qcomicbook
  - qmediathekview
  - qstopmotion
  - qt-box-editor
  - ricochet
  - rocket
  - swift-im
  - tensor
  - traverso
  - valentina
  - write_stylus
  - yabause

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84673
base-commit: 81902419ddb83f4d3cbe1750317ce1669e2ca73e
