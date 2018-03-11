From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: Segmentation fault
Date: Sun, 11 Mar 2018 17:38:18 +0000
Message-ID: <36815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36815
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[davidak@dc7800:~]$ nix run -f ~/nixpkgs/ kdenlive -c kdenlive
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "file"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "file"
kf5.kio.core: "URL cannot be listed\nfile:///home/davidak/.local/share/kdenlive/library"
QFSFileEngine::open: No file name specified
QFSFileEngine::open: No file name specified
++++++++
Switching audio backend to:  "sdl_audio" 
++++++++++
qrc:/qml/kdenliveclipmonitor.qml:1:1: module "QtQuick.Controls" is not installed
qrc:/qml/kdenliveclipmonitor.qml:3:1: module "QtQuick" is not installed
qrc:/qml/kdenliveclipmonitor.qml:2:1: module "QtQuick.Controls.Styles" is not installed
qrc:/qml/kdenliveclipmonitor.qml:1:1: module "QtQuick.Controls" is not installed
qrc:/qml/kdenliveclipmonitor.qml:3:1: module "QtQuick" is not installed
qrc:/qml/kdenliveclipmonitor.qml:2:1: module "QtQuick.Controls.Styles" is not installed
qrc:/qml/kdenliveclipmonitor.qml:1:1: module "QtQuick.Controls" is not installed
qrc:/qml/kdenliveclipmonitor.qml:3:1: module "QtQuick" is not installed
qrc:/qml/kdenliveclipmonitor.qml:2:1: module "QtQuick.Controls.Styles" is not installed
Segmentation fault
```

also affects 18.03

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

nixpkgs at commit 53ec101edd0dafd55a3d5dab4bd695ea39958a62 (latest master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36815
