From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT_INSTALL_PLUGINS is pointing to qtbase directory while building the package
Date: Sun, 11 Feb 2018 18:10:14 +0000
Message-ID: <34854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34854
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to build `qtstyleplugin-kvantum`, I had some troubles with that before, style file was skipped and I need to put it manually. Now it actually tries to put it in qtbase directory

```
installing
install flags: install SHELL=/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash gsettingsschemadir=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4/share/gsettings-schemas/qtstyleplugin-kvantum-0.10.4/glib-2.0/schemas/ gsettingsschemadir=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4/share/gsettings-schemas/qtstyleplugin-kvantum-0.10.4/glib-2.0/schemas/
cd style/ && ( test -e Makefile || /nix/store/ibfm5z49nv2jvdcv4wk0p5d4pp8czk4f-qtbase-5.10.0-dev/bin/qmake -o Makefile /tmp/nix-build-qtstyleplugin-kvantum-0.10.4.drv-0/source/Kvantum/style/style.pro PREFIX=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4 NIX_OUTPUT_OUT=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4 NIX_OUTPUT_DEV=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4 NIX_OUTPUT_BIN=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4 NIX_OUTPUT_DOC=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4/share/doc/qt-5.10 NIX_OUTPUT_QML=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4/lib/qt-5.10/qml NIX_OUTPUT_PLUGIN=/nix/store/n46izw65ki0bmw86vw3ic4vr09w5ccyw-qtstyleplugin-kvantum-0.10.4/lib/qt-5.10/plugins QMAKE_LRELEASE=/nix/store/y55mv4zyya9xcv7gf7yxhnj1pi7jv5x9-qttools-5.10.0-dev/bin/lrelease ) && make -f Makefile install
make[1]: Entering directory '/tmp/nix-build-qtstyleplugin-kvantum-0.10.4.drv-0/source/Kvantum/style'
mkdir: cannot create directory '/nix/store/0f0z5yd348bjaqbwdzsla874w3fpzb2z-qtbase-5.10.0/lib/qt-5.10': Permission denied
```
looks like it tries to install it to `QT_INSTALL_PLUGINS`:
`Kvantum/style/style.pro`
```
#MAKE INSTALL
target.path = $$[QT_INSTALL_PLUGINS]/styles
```
I'm not too familiar with qt and nix, just want to make kvantum work on NixOS. 
Link to kvantum, if it helps: https://github.com/tsujan/Kvantum


### Steps to reproduce
`nix-env -iA nixos.libsForQt5.qtstyleplugin-kvantum`


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03pre127302.e860b651d6e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127302.e860b651d6e"`
 - channels(bugworm): `"nixpkgs-18.03pre127302.e860b651d6e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34854
