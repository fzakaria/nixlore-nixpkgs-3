From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qml not installed for qtcharts
Date: Thu, 17 Aug 2017 13:32:15 +0000
Message-ID: <28343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28343
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

QtCharts has a c++ and QML api. At the moment the QML parts are not installed.

https://doc.qt.io/qt-5/qtcharts-index.html

#28336 is a similar issue, but there QML files are installed, but the QML2_IMPORT_PATH is not set.

### Steps to reproduce

1) nix-env -i qtcharts
2) find /nix/store/\*qtcharts* -name '*.qml'

## Technical details

* System: (NixOS: 17.03.1623.138313fe01 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: nix-env (Nix) 1.11.13 and 17.09pre-git
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28343
