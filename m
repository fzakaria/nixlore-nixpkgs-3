From: "arafangion" <arafangion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.qt5.full can't run the qml qtquick hello world.
Date: Fri, 14 Dec 2018 05:21:04 +0000
Message-ID: <51990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51990
X-GitHub-Login: arafangion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am very new to qt, and qtquick so it's entirely possible I have no clue here. :)  Regardless, I expected the following qml 'hello world' application from https://wiki.qt.io/Introduction_to_Qt_Quick to work:

```
import QtQuick 1.1

Rectangle {
 width: 300
 height: 200
 Text {
   anchors.horizontalCenter: parent.horizontalCenter
   anchors.verticalCenter: parent.verticalCenter
   text: "Hello World"
 }
}
```

I expected a window showing "Hello World".

Instead, I got the following:

```
> qml test.qml
QQmlApplicationEngine failed to load component
file:///home/arahael/src/test/test.qml:1 module "QtQuick" is not installed

qml: Did not load any objects, exiting.

```

### Steps to reproduce

1. Write application as above, naming the file as, eg, 'test.qml'.
2. Install qt5.full: `nix-env -i nixos.qt5.full`
3. Run the application: `qml test.qml`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1446.db561c90ef3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51990
