From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura is missing dependency on Qt5 stuff
Date: Tue, 19 Feb 2019 08:59:34 +0000
Message-ID: <56039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56039
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cura does not start if Qt is not installed, but aborts after the spash screen. The log includes an error about missing QtQuick.controls.

```
QQmlApplicationEngine failed to load component
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:8 module "QtQuick.Dialogs" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:6 module "QtQuick.Controls.Styles" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:5 module "QtQuick.Controls" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:8 module "QtQuick.Dialogs" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:6 module "QtQuick.Controls.Styles" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:5 module "QtQuick.Controls" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:8 module "QtQuick.Dialogs" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:6 module "QtQuick.Controls.Styles" is not installed
file:///nix/store/11iwwhkk2a6ccq4lz4338xa3mjmlwjia-cura-3.6.0/share/cura/resources/qml/Cura.qml:5 module "QtQuick.Controls" is not installed
```

### Steps to reproduce

nix-shell -p cura --run "cura"

Workaround:

nix-shell -p cura qt5.full --run "cura"

## Technical details

I don't run a complete desktop environment, but use i3 and a minimal installation. I would like to run qt apps once in a while, though, usually in a nix shell. It would be nice if that were supported without knowing about the secret sauce :)

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.03.git.36f3160 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/home/marcus/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56039
