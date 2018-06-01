From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install GOG games
Date: Fri, 01 Jun 2018 16:18:49 +0000
Message-ID: <41364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41364
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It's impossible to install GOG games that are in a mojosetup shell file, due to NixOS's structure.
Is it possible to create an expression to allow this use case, or even better, the ability to emulate a "normal" Linux distribution on top of NixOS?

### Steps to reproduce
Try to install the .sh setup file from a game like Besiege that GOG provides.
```
./besiege_en_v0_6_17054.sh
Verifying archive integrity... All good.
Uncompressing Besiege (GOG.com)  100%  
Collecting info for this system...
Operating system: linux
CPU Arch: x86_64
trying mojosetup in bin/linux/x86_64
USING en_US
./startmojo.sh: line 55: /tmp/selfgz2109529507/bin/linux/x86_64/mojosetup: No such file or directory
Error: Couldn't run mojosetup
./besiege_en_v0_6_17054.sh: line 517: /bin/rm: No such file or directory
```
The reason the `mojosetup` binary fails is because it's dynamically linked to `/bin64/linux-whatever.so`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.46, NixOS, 18.03.132545.c40fdcd26c2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41364
