From: "SmilingHorse" <SmilingHorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nouveau needs video decode firmwares from the nvidia driver
Date: Thu, 13 Dec 2018 14:06:14 +0000
Message-ID: <51944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51944
X-GitHub-Login: SmilingHorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nouveau needs the video decode firmwares off the nvidia driver or it shows errors like this (on NVS 300):
`
[  105.939160] nouveau 0000:01:00.0: Direct firmware load for nouveau/nva8_fuc084 failed with error -2
`
`
[  105.939174] nouveau 0000:01:00.0: Direct firmware load for nouveau/nva8_fuc084d failed with error -2
`
`
[  105.939177] nouveau 0000:01:00.0: msvld: unable to load firmware data
`
`
[  105.939183] nouveau 0000:01:00.0: msvld: init failed, -19
`

Without those decoding is done by software and can get EXTREMELY intensive. nouveau can't distribute those per-license so it's left out for the distributions to do: https://nouveau.freedesktop.org/wiki/VideoAcceleration/

A similar issue over at gentoo: https://forums.gentoo.org/viewtopic-t-1059824-start-0.html

The relevant Arch package: https://aur.archlinux.org/packages/nouveau-fw

The relevant Gentoo package: https://packages.gentoo.org/packages/sys-firmware/nvidia-firmware

### Steps to reproduce

Play a video with nouveau in Firefox or VLC.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1023.06fb0253afa (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(lvl1codeMonkey): `""`
 - channels(root): `"nixos-18.09.1023.06fb0253afa, small-18.09.1127.c341f56928c, stable-18.09.1023.06fb0253afa, unstable-19.03pre155767.8070a6333f3, unstable-small-19.03pre157721.7d24cf8ea99"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51944
