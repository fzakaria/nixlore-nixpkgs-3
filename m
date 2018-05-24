From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kate fails to start unless QT_QPA_PLATFORM_PLUGIN_PATH is set
Date: Thu, 24 May 2018 15:23:49 +0000
Message-ID: <41026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41026
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kate fails with:

    This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

### Steps to reproduce
```
$ nix-shell --pure -p kate --run "XAUTHORITY=$XAUTHORITY DISPLAY=$DISPLAY kate"
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
```
This works (kate starts, opens its main window, runs fine):
```
$ nix-shell --pure -p kate --run "XAUTHORITY=$XAUTHORITY DISPLAY=$DISPLAY QT_QPA_PLATFORM_PLUGIN_PATH=$(nix-build '<nixpkgs>' -A qt5.qtbase)/lib/qt-5.10/plugins/platforms kate"
```
`qtbase` should probably set that variable, and `kate` wrap it?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3254.967e40787c5 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre140004.425ff431aba, nixos-17.09.3254.967e40787c5"`
 - channels(clacke): `"nixpkgs-18.09pre140004.425ff431aba"`
 - nixpkgs: `/home/clacke/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41026
