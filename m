From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Thu, 28 Jul 2016 03:39:19 +0000
Message-ID: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Main changes
- Add support for Mac OS X (currently only Qt4 version 4.8 is available for Darwin).
- Add new Qt modules: QtMacExtras, QtQuickControls2, QtSCXML, QtSerialBus.
- Other minor changes:
  - Modify _maintainers/scripts/generate-qt.sh_ to fetch tarballs using TLS.
  - Change _substituteInPlace_ instances for _grep_ (otherwise it fails building in Darwin).
  - Build QtMultimedia with _openal_ support.
  - Build QtImageFormats with _libmng_, _libwebp_ and _jasper_ support.
  - Build Qt using systems _double-conversion_ library.
  - Build QtConnectivity with bluez support (Linux).
  - Remove line that fixed bison to bison2. It was a workaround to a bug that was fixed with Qt 5.2.0 ([see this](https://bugreports.qt.io/browse/QTBUG-32913)).
###### TO-DO
- [ ] Fix issue causing regression in Nixos.
- [ ] Figure out why some _dylib_s aren't found by _ld_ (Darwin).
- [ ] Figure out why the Travis build failed for Xcode:
  
  `The invocation of "nix-build -A qt57.qtdoc -A qt57.libdbusmenu -A qt57.qca-qt5 -A qt57.full -A qt57.qtconnectivity -A qt57.qtquickcontrols2 -A qt57.qtmacextras -A qt57.poppler -A qt57.qtmultimedia -A qt57.qtscript -A qt57.qtgraphicaleffects -A qt57.libcommuni -A qt57.qtxmlpatterns -A qt57.qtsensors -A qt57.accounts-qt -A qt57.qtscxml -A qt57.qtsvg -A qt57.qtquickcontrols -A qt57.grantlee`
- [ ] ~~Add _qtstyleplugins_ as a library separate from Qt5.~~
- [ ] Check for [#17413](https://github.com/NixOS/nixpkgs/pull/17413). A rebase and a fix may be needed if it is merged before this one.
- [ ] Check for [#16561](https://github.com/NixOS/nixpkgs/pull/16561). It enables building the QtWebEngine module in Qt 5.6.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [X] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17328
base-commit: 5120af001f2bb163b58c41c84b11a0c136a207fe
