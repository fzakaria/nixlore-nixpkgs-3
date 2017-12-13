From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DisplayLink segfaults
Date: Wed, 13 Dec 2017 01:32:43 +0000
Message-ID: <32623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32623
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have 2 DisplayLink devices. They work on Ubuntu machines.

/cc @abbradar

### Steps to reproduce

1. enable displaylink support
```
  services.xserver.videoDrivers = [ "displaylink" ];
  nixpkgs.config.allowUnfree = true;
```
2. connect displaylink device

```
[root@dc7800:~]# dmesg -T
[...]
[Wed Dec 13 02:22:33 2017] usb 1-5: device descriptor read/64, error -110
[Wed Dec 13 02:22:33 2017] usb 1-5: New USB device found, idVendor=17e9, idProduct=01d7
[Wed Dec 13 02:22:33 2017] usb 1-5: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[Wed Dec 13 02:22:33 2017] usb 1-5: Product: HP USB Graphics Adap
[Wed Dec 13 02:22:33 2017] usb 1-5: Manufacturer: DisplayLink
[Wed Dec 13 02:22:33 2017] usb 1-5: SerialNumber: 127130
[Wed Dec 13 02:22:33 2017] [drm] vendor descriptor length:22 data:22 5f 01 00 20 05 00 01 03 04 02
[Wed Dec 13 02:22:33 2017] EDID block is all zeroes
[Wed Dec 13 02:22:33 2017] udl 1-5:1.0: DVI-I-3: EDID invalid.
[Wed Dec 13 02:22:33 2017] udl 1-5:1.0: fb2: udldrmfb frame buffer device
[Wed Dec 13 02:22:33 2017] [drm] Supports vblank timestamp caching Rev 2 (21.10.2013).
[Wed Dec 13 02:22:33 2017] [drm] No driver support for vblank timestamp query.
[Wed Dec 13 02:22:33 2017] [drm] Initialized udl on minor 2
[Wed Dec 13 02:22:33 2017] EDID block is all zeroes
[Wed Dec 13 02:22:33 2017] udl 1-5:1.0: DVI-I-3: EDID invalid.
[Wed Dec 13 02:22:33 2017] EDID block is all zeroes
[Wed Dec 13 02:22:33 2017] udl 1-5:1.0: DVI-I-3: EDID invalid.
[Wed Dec 13 02:22:35 2017] .DisplayLinkMan[2617]: segfault at 3ff279 ip 00007faa553047d3 sp 00007ffccca89f08 error 4 in ld-2.25.so[7faa552eb000+23000]
```

```
[root@dc7800:~]# systemctl status dlm
● dlm.service - DisplayLink Manager Service
   Loaded: loaded (/nix/store/r39bj2xgnf3psnmj9ppzz5nykx4vlrcn-unit-dlm.service/dlm.service; linked; vendor preset: enabled)
   Active: activating (auto-restart) (Result: signal) since Wed 2017-12-13 02:27:51 CET; 4s ago
  Process: 3759 ExecStart=/nix/store/166dvs6jmihxxx2mzypyc6yn7kqqkcdi-displaylink-1.3.52/bin/DisplayLinkManager (code=killed, signal=SEGV)
  Process: 3748 ExecStartPre=/nix/store/sykgfnnc0p1hlr6lcqdpv1a9sa19mi42-unit-script/bin/dlm-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 3759 (code=killed, signal=SEGV)
      CPU: 11ms

Dec 13 02:27:51 dc7800 systemd[1]: dlm.service: Failed with result 'signal'.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.68, NixOS, 17.09.2356.cb751f9b1c3 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2356.cb751f9b1c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32623
