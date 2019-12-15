From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma 5.16.5 notification area crash.
Date: Sun, 15 Dec 2019 02:11:20 +0000
Message-ID: <75674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75674
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With nixOS 19.09 KDE Plasma desktop installed, the notification area intermittently crashes, perhaps once every few days, and displays a red "X" in the notification area and an error message in that area of: `Error loading QML file: file:///nix/store/9jmb4agsxdklncfc1qw6ba89b8ha8a36/plasma-workspace-5.16.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/main.qml:25:1: module "org.kde.kirigami" is not installed` in the area where widgets used to be.  Restarting the display manager or rebooting fixes the issue temporarily.

**To Reproduce**
This appears to happen randomly.

**Screenshots**
![notification-area-error](https://user-images.githubusercontent.com/39752197/70856965-e3ea8c00-1eb3-11ea-8cdb-10ab0c442204.png)

**Additional context**
Another user has reported this [here](https://logs.nix.samueldr.com/nixos/2019-12-05#;kirik).  The qtquickcontrols2 package appears to already be installed at the latest packaged version (example path /nix/store/brbvqfl6d1nvzx3n1aqc3g3i6bfr2gyr-qtquickcontrols2-5.12.3-bin/lib/qt-5.12.3/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so exists).  However, KDE plasma version appears to be 5.16.5.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixosunstablesmall-20.03pre205123.2cf477f28da, nixosunstable-20.03pre204199.3140fa89c51, nixos-19.09.1549.45ea6092203"`
 - channels(user): `"nixosUser-19.09.1549.45ea6092203`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  pkgs.plasma-desktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75674
