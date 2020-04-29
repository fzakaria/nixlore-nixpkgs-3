From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Wed, 29 Apr 2020 12:15:55 +0000
Message-ID: <86317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To fix #52457.

 This is achieved by patching qtbase `qmake/generators/makefile.cpp` to
    unconditionally add the missing `-I${includedir}`. The include path is
    otherwise conditioned on whether it is already available or not. Since there is
    no unified set of system include paths in nix this cause problems as reported
    in #52457.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested a _sample_ compilation of pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

pkg-config when this fix is applied to staging:
```
 $ grep "Cflags" /nix/store/szikc0g33cgh55ihkfwi983z0psw0ciz-qtdeclarative-5.12.7-dev/lib/pkgconfig/*
/nix/store/szikc0g33cgh55ihkfwi983z0psw0ciz-qtdeclarative-5.12.7-dev/lib/pkgconfig/Qt5Qml.pc:Cflags: -DQT_QML_LIB -I${includedir}/QtQml -I${includedir}
/nix/store/szikc0g33cgh55ihkfwi983z0psw0ciz-qtdeclarative-5.12.7-dev/lib/pkgconfig/Qt5Quick.pc:Cflags: -DQT_QUICK_LIB -I${includedir}/QtQuick -I${includedir}
/nix/store/szikc0g33cgh55ihkfwi983z0psw0ciz-qtdeclarative-5.12.7-dev/lib/pkgconfig/Qt5QuickTest.pc:Cflags: -DQT_QMLTEST_LIB -I${includedir}/QtQuickTest -I${includedir}
/nix/store/szikc0g33cgh55ihkfwi983z0psw0ciz-qtdeclarative-5.12.7-dev/lib/pkgconfig/Qt5QuickWidgets.pc:Cflags: -DQT_QUICKWIDGETS_LIB -I${includedir}/QtQuickWidgets -I${includedir}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86317
base-commit: c89072465c75c1a9acf51d623cdbc51d1f37c168
