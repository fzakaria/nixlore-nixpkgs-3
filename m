From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SwipeView module is missing from Qt 5.7.
Date: Sat, 18 Feb 2017 16:04:02 +0000
Message-ID: <22946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22946
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Qt 5.7 comes with new modules e.g. SwipeView.

https://doc.qt.io/qt-5/qml-qtquick-controls2-swipeview.html

This module is not installed when installing qt57.qtquickcontrols

### Steps to reproduce
```bash
nix-shell -p qt57.qtquickcontrols
find /nix/store/*qtquickcontrols-5.7* -name SwipeView.qml
```
This gives no results. Perhaps, for some reason the version of QtQuick.Controls is < 2.1.

## Technical details

* Nixpkgs version: nixpkgs release 16.09 and nixpkgs master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22946
