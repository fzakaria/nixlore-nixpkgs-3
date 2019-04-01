From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X (display-manager.service) fails to start
Date: Mon, 01 Apr 2019 13:26:15 +0000
Message-ID: <58678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58678
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

May be related to #58275 and/or #55255

The display manager fails to start. I just get a cursor on the top left of the screen. I tried with multiple display managers (and with startx) and the same happens. I also tried with the installer image, same thing.

`nomodeset` also doesn't work: X just crashes outright.

Logs:
[normal boot](https://github.com/NixOS/nixpkgs/files/3029591/dmlog.log)
[with nomodeset](https://github.com/NixOS/nixpkgs/files/3029590/dmlog-nomodeset.log)

The issue happened between `NixOS 19.03.git.36f3160` (kernel 4.14.98) and `NixOS 19.09pre173349.07b42ccf2de` (kernel 4.19.30) (probably near the first, since I attempted multiple times to upgrade, and `NixOS 19.09pre173349.07b42ccf2de` is just the last attempt)

### Steps to reproduce

Requires hardware: ACER ES1-131 (Intel integrated graphics)

Just boot the graphical installer image and try to start the dm.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.03.git.36f3160 (Koi)` ← I rollbacked, see above for the problematic nixos version
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173349.07b42ccf2de"`
 - channels(fgaz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58678
