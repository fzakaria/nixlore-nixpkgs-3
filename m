From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evdi broken: /build/source/module/evdi_drv.h:23:10: fatal error: linux/reservation.h: No such file or directory
Date: Fri, 29 Nov 2019 23:06:10 +0000
Message-ID: <74698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74698
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tried to update my unstable installation and it fails on evdi compliation:
```
'/nix/store/j5gbwl29jg11sgc8cjk2h8v95sq06fiy-busybox-1.31.1/sbin/cut' -> '/nix/store/jfc463n33x86wn3ylclag0gwyx80mz7z-extra-utils/bin/cut'
building '/nix/store/2iywkkpvirmmj0sn2xlb3b2ji9mmkzjk-fc-cache.drv'...
In file included from /build/source/module/evdi_drv.c:16:
/build/source/module/evdi_drv.h:23:10: fatal error: linux/reservation.h: No such file or directory
 #include <linux/reservation.h>
          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03pre202088.e89b21504f3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(hyper): `"nixos-19.09pre185402.5eac339829b"`
 - channels(root): `"nixos-20.03pre203172.0ee0489d42e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74698
