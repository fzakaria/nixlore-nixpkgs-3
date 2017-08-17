From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QML2_IMPORT_PATH is not set by package qtquickcontrols2
Date: Thu, 17 Aug 2017 09:18:49 +0000
Message-ID: <28336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28336
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package qtquickcontrols2 does not set QML2_IMPORT_PATH, so the qml files cannot be found.

#### workaround

```bash
export  QML2_IMPORT_PATH=$QML2_IMPORT_PATH:$(nix-env --query --no-name --out-path  qtquickcontrols2)/lib/qt-5.9/qml
```

### Steps to reproduce

1) install qtquickcontrols2
2)
Write this to test.qml

```qml
import QtQuick.Controls 2.2

Page {
    id: page
    hoverEnabled: true
    Label {
        text: "Hello QtQuick.Controls 2"
        font.pixelSize: 100
        font.italic: page.hovered
    }
}
```
3) open `qmlscene test.qml`

## Technical details

* System: (NixOS: 17.03.1623.138313fe01 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: nix-env (Nix) 1.11.13 and 17.09pre-git
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28336
