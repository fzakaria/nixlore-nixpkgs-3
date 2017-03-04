From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unclutter-xfixes does not work on boot
Date: Sat, 04 Mar 2017 16:57:17 +0000
Message-ID: <23491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23491
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Even when my `configuration.nix` contains

```
services.unclutter-xfixes.enable = true;
```

I still need to manually do `systemctl --user start unclutter-xfixes` every time I reboot.

It appears as though the service is enabled but never starts:

```
 ❯ systemctl --user status unclutter-xfixes                                                                                                                                                                                                                    [16:48:56]
● unclutter-xfixes.service - unclutter-xfixes
   Loaded: loaded (/nix/store/i3fzyb9jlvd87w85wd1wm3xs41jb77zp-unit-unclutter-xfixes.service/unclutter-xfixes.service; static; vendor preset: enabled)
   Active: inactive (dead)
```

## Technical details

* System: NixOS: `16.09.1803.40de598 (Flounder)`
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1803.40de598"

(I copied https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/unclutter-xfixes.nix and included it in my `configuration.nix`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23491
