From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Wed, 19 Feb 2020 17:19:15 +0000
Message-ID: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When plasmashell crashes for whatever reason, it is automatically restarted. Unfortunately at restart the `.plasmashell-wrapped` binary is invoked directly without the `plasmashell` wrapping script, causing some environmental paths to be missing.
Because of this, some plasmoids (widgets) like the system tray or media player control do not work properly, but display the following error message:

media player control:
```
Error loading QML file: file:///nix/store/mxhd4fsbp2z52fajsvp0k21bsm98qwqq-plasma-workspace-5.16.5/share/plasma/plasmoids/org.kde.plasma.mediacontroller/contents/ui/main.qml:145:34: Type ExpandedRepresentation unavailable
file:///nix/store/mxhd4fsbp2z52fajsvp0k21bsm98qwqq-plasma-workspace-5.16.5/share/plasma/plasmoids/org.kde.plasma.mediacontroller/contents/ui/ExpandedRepresentation.qml:127:5: Type PlasmaComponents3.ComboBox unavailable
file:///nix/store/i1mscjkn8fqvmrp5vcnnc3dprb3776gb-system-path/lib/qt-5.12.3/qml/org/kde/plasma/components.3/ComboBox.qml:23:1: module "QtQuick.Controls" version 2.5 is not installed
```

system tray:
``` 
Error loading QML file: file:///nix/store/mxhd4fsbp2z52fajsvp0k21bsm98qwqq-plasma-workspace-5.16.5/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/main.qml:25:1: module "org.kde.kirigami" is not installed
```

Additionally the wallpaper is missing.

**To Reproduce**

The fact that plasmashell is crashing from time to time is another issue, which I unfortunately cannot reproduce properly.
This issue is about the recovery mechanism being broken. 

**Expected behavior**

The restart mechanism is supposed to launch the wrapper script `plasmashell` instead of the unwrapped binary `.plasmashell-wrapped`.
Unfortunately the binary doesn't seem to contain a direct path reference to what needs to be restarted (according to `strings`), so the restart mechanism itself might be in need of patching.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![Screenshot of what used to be the media player control plasmoid](https://user-images.githubusercontent.com/1479555/74857417-eea61f00-5343-11ea-94d9-33414d30bdbb.png)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 19.09.git.b3ca241 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"home-manager-19.09, nixos-19.09.2079.8731aaaf8b3, nixos-unstable-20.03pre212208.8130f3c1c2b"`
 - channels(user): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80550
