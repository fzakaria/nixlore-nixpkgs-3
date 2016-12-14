From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: can not pair with steam controller
Date: Wed, 14 Dec 2016 22:58:38 +0000
Message-ID: <21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21159
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't pair Steam Controller with steam.

From the startup log this bit could be relevant:
```
Created shared memory when not owner SteamController_Shared_mem
CHIDDeviceListSDL(): Couldn't load libSDL2-2.0.so.0, not enumerating devices
```
No controllers detected. Even though the udev rule exists and device access is set ( see #10646)
```
ls -l /dev/input/by-id 

lrwxrwxrwx 1 root root  9 14. Dez 23:44 usb-Valve_Software_Steam_Controller-event-mouse -> ../event0
lrwxrwxrwx 1 root root  9 14. Dez 23:44 usb-Valve_Software_Steam_Controller-mouse -> ../mouse0
```
```
ls -l /dev/input
crw-rw---- 1 root input 13, 64 14. Dez 23:44 event0
crw-rw---- 1 root input 13, 32 14. Dez 23:44 mouse0
```
```
id
uid=1000(bara) gid=1000(bara) groups=1000(bara),1(wheel),17(audio),26(video),55(adm),100(users),131(docker),174(input)
```
### Steps to reproduce

on nixos 16.09

1. add udev rules for steam controller see #10646
2. add `steam` to packages list
3. run `nixos-rebuild switch`
4. start steam
5. start big picture mode
6. go to settings and try to pair controller

## Technical details

* System: `nixos-version`, 16.09.1119.ece0cea (Flounder)
* Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 16.09.1119.ece0cea

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21159
