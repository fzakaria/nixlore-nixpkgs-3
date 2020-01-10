From: "Laobiz" <Laobiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enpass package only working with root privileges
Date: Fri, 10 Jan 2020 13:08:29 +0000
Message-ID: <77435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77435
X-GitHub-Login: Laobiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to start the Enpass password manager as non-root user you get the following error message:
```
QQmlApplicationEngine failed to load component
qrc:/qml/Enpass.qml:23 Type ApplicationWindow unavailable
file:///nix/store/b1kg6y4817i64cqvjkhy00w6czjf13km-qtquickcontrols2-5.12.3-bin/lib/qt-5.12.3/qml/QtQuick/Controls.2/Fusion/ApplicationWindow.qml:37 module "QtQuick" version 2.12 is not installed

[1]    8874 segmentation fault (core dumped)  Enpass
```
It runs normally when you start it as root.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Enpass package through environment.systemPackages or users.users.<name>.packages
2. Start Enpass with the terminal.

**Expected behavior**
Should also be working as normal user.

**Additional context**
As DesktopManager KDE Plasma is used. Running on NixOs 19.09

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1784.fd4ccdbe3a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```
# a list of nixos modules affected by the problem
module: enpass
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77435
