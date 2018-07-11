From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoom GUI is not shown
Date: Wed, 11 Jul 2018 12:55:42 +0000
Message-ID: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Zoom GUI is not shown on current master (https://github.com/NixOS/nixpkgs/commit/1539167d215841a966b8395c1025d66812d63d31)
This started to happen after package refactoring (https://github.com/NixOS/nixpkgs/pull/42742, https://github.com/NixOS/nixpkgs/pull/42922, https://github.com/NixOS/nixpkgs/pull/43149), and not due to package upgrade (I've checked that).

I've documented some findings already https://github.com/NixOS/nixpkgs/pull/43149#issuecomment-403320716

ping @matthewbauer @tadfisher @shlevy @srhb @domenkozar and other Zoom users. Am I alone with this issue?
### Steps to reproduce
```
$ nix-env -if https://github.com/nixos/nixpkgs/archive/master.tar.gz -A zoom-us -p ~/zoom-us-nix-profile
$ ~/zoom-us-nix-profile/bin/zoom-us 
zoom started.
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: 54:13:79:91:A6:8F][client: Linux][OS: NixOS 18.09.pre.5da8543 (Jellyfish)][Hardware: CPU Core:2 Frenquency:2.5 G Memory size:15951MB CPU Brand:Intel(R) Core(TM) i5-7200U CPU @ 2.50GHz GPU Brand:][Req ID: ]
Linux Client Version is 2.2.128200.0702
QSG_RENDER_LOOP is 
XDG_CURRENT_DESKTOP = GNOME;   GDMSESSION = gnome3
Graphics Card Info:: 00:02.0 VGA compatible controller: Intel Corporation HD Graphics 620 (rev 02)
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name: gnome3 
^C
```
At this moment no GUI (no greeting window) is shown.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.10, NixOS, 18.09.pre.5da8543 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.09pre142796.4b649a99d84, nixpkgs-18.09pre142651.95a8cb3ade1"`
 - channels(danbst): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43350
