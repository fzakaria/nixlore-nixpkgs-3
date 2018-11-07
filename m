From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGroundControl .desktop does not work
Date: Wed, 07 Nov 2018 13:22:45 +0000
Message-ID: <49870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49870
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In the file `/nix/store/**qgroundcontrol**/share/applications/qgroundcontrol.desktop` a non existing shell script is referenced as executable:
```
[Desktop Entry]
Type=Application
Name=QGroundControl
GenericName=Ground Control Station
Comment=UAS ground control station
Icon=qgroundcontrol
Exec=qgroundcontrol-start.sh
Terminal=false
Categories=Utility;
````
The binary in `bin` is called `QGroundControl`. Please change the `Exec=` line in the `.desktop` file accordingly.

### Steps to reproduce
+ install software
+ try to run it through a launcher

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09.1206.6d6e4e6b558 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1206.6d6e4e6b558"`
 - channels(wucke13): `"nixos-unstable-small-19.03pre158251.50602de85e3, nixpkgs-unstable-19.03pre157897.c9e13806267"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49870
