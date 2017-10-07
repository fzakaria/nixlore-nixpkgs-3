From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Radeon issue with latest kernel?
Date: Sat, 07 Oct 2017 11:56:09 +0000
Message-ID: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sorry, I do not have a better name for this issue. Feel free to rename.
After  my latest `nixos-rebuild switch` (and the one before), the xserver does not come up anymore. The journal from the first reboot (nixos-unstable at 3fe7cddc30) is attached below.

- Radeon R9 270 X graphics card if that matters (I guess it does)

```
  services.xserver.videoDrivers = [ "ati" ];
```

### Steps to reproduce

I honestly don't know. Maybe the driver is the issue, maybe the kernel, maybe the combination with the hardware.

## Technical details

(Of the last running version of my system)

* System: 18.03pre116062.116c34a748 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre117327.3fe7cddc30"
* Sandboxing enabled: build-use-sandbox = true

---

```
Okt 07 13:35:50 lucy X[1277]: (**) FontPath set to:
Okt 07 13:35:50 lucy X[1277]:         /nix/store/pzk3fy2yqchii8347zkj9lapf61w8ccj-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/ikf5g5cyifvvm2i967dja8zplikhnn9x-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/28g8nbnya8k28jwc5iwrgrx5i3bffj7v-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/ajn28hkgw5jj8j3jhl6y85ibf310sqnp-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/xvgsdr5zyzf39cssbgrhzwmnq1qyvg5q-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/n3x8iq4k11vc7b4wzjiz108494mw22s7-unifont-10.0.06/share/fonts,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/ki0ihyynya81pbxq6nxhv50d3hsj2hmy-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Okt 07 13:35:50 lucy X[1277]:         /nix/store/wmzhl4sajsr2zv7chg6f6ml66xdhr81m-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Okt 07 13:35:50 lucy X[1277]: (**) ModulePath set to "/nix/store/ci54zla870h7hfr4c1r9f5g5065kblg3-xf86-video-ati-7.9.0/lib/xorg/modules/drivers,/nix/store/xr7lizkhfx7sn2h8s20f30kjxjrz9zyd-xorg-server-1.19.3/lib/xorg/modules,/nix/store/xr7lizkhfx7sn2h8s20f30kjxjrz9zyd-xorg-s
Okt 07 13:35:50 lucy X[1277]: (II) The server relies on udev to provide the list of input devices.
Okt 07 13:35:50 lucy X[1277]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Okt 07 13:35:50 lucy X[1277]: (II) Loader magic: 0x823d60
Okt 07 13:35:50 lucy X[1277]: (II) Module ABI versions:
Okt 07 13:35:50 lucy X[1277]:         X.Org ANSI C Emulation: 0.4
Okt 07 13:35:50 lucy X[1277]:         X.Org Video Driver: 23.0
Okt 07 13:35:50 lucy X[1277]:         X.Org XInput driver : 24.1
Okt 07 13:35:50 lucy X[1277]:         X.Org Server Extension : 10.0
Okt 07 13:35:50 lucy X[1277]: (++) using VT number 7
Okt 07 13:35:50 lucy X[1277]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Okt 07 13:35:50 lucy X[1277]: (II) xfree86: Adding drm device (/dev/dri/card0)
Okt 07 13:35:50 lucy systemd[1]: ipfs.service: Control process exited, code=exited status=1
Okt 07 13:35:50 lucy systemd[1]: Failed to start IPFS Daemon.
Okt 07 13:35:50 lucy systemd[1]: ipfs.service: Unit entered failed state.
Okt 07 13:35:50 lucy systemd[1]: ipfs.service: Failed with result 'exit-code'.
Okt 07 13:35:50 lucy X[1277]: (--) PCI:*(0:1:0:0) 1002:6810:1462:3030 rev 0, Mem @ 0xc0000000/268435456, 0xfea00000/262144, I/O @ 0x0000e000/256, BIOS @ 0x????????/131072
Okt 07 13:35:50 lucy X[1277]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Okt 07 13:35:50 lucy X[1277]: (II) "glx" will be loaded by default.
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "glx"
Okt 07 13:35:50 lucy X[1277]: (II) Loading /nix/store/xr7lizkhfx7sn2h8s20f30kjxjrz9zyd-xorg-server-1.19.3/lib/xorg/modules/extensions/libglx.so
Okt 07 13:35:50 lucy X[1277]: (II) Module glx: vendor="X.Org Foundation"
Okt 07 13:35:50 lucy X[1277]:         compiled for 1.19.3, module version = 1.0.0
Okt 07 13:35:50 lucy X[1277]:         ABI class: X.Org Server Extension, version 10.0
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "ati"
Okt 07 13:35:50 lucy X[1277]: (II) Loading /nix/store/ci54zla870h7hfr4c1r9f5g5065kblg3-xf86-video-ati-7.9.0/lib/xorg/modules/drivers/ati_drv.so
Okt 07 13:35:50 lucy X[1277]: (II) Module ati: vendor="X.Org Foundation"
Okt 07 13:35:50 lucy X[1277]:         compiled for 1.19.3, module version = 7.9.0
Okt 07 13:35:50 lucy X[1277]:         Module class: X.Org Video Driver
Okt 07 13:35:50 lucy X[1277]:         ABI class: X.Org Video Driver, version 23.0
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "radeon"
Okt 07 13:35:50 lucy X[1277]: (II) Loading /nix/store/ci54zla870h7hfr4c1r9f5g5065kblg3-xf86-video-ati-7.9.0/lib/xorg/modules/drivers/radeon_drv.so
Okt 07 13:35:50 lucy X[1277]: (II) Module radeon: vendor="X.Org Foundation"
Okt 07 13:35:50 lucy X[1277]:         compiled for 1.19.3, module version = 7.9.0
Okt 07 13:35:50 lucy X[1277]:         Module class: X.Org Video Driver
Okt 07 13:35:50 lucy X[1277]:         ABI class: X.Org Video Driver, version 23.0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON: Driver for ATI/AMD Radeon chipsets:
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility X600 (M24), ATI FireMV 2400,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility X300 (M24), ATI FireGL M24 GL,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X600 (RV380), ATI FireGL V3200 (RV380),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon IGP320 (A3), ATI Radeon IGP330/340/350 (A4),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9500, ATI Radeon 9600TX, ATI FireGL Z1, ATI Radeon 9800SE,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9800, ATI FireGL X2, ATI Radeon 9600, ATI Radeon 9600SE,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9600XT, ATI FireGL T2, ATI Radeon 9650, ATI FireGL RV360,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 7000 IGP (A4+), ATI Radeon 8500 AIW,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon IGP320M (U1), ATI Radeon IGP330M/340M/350M (U2),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 7000 IGP, ATI Radeon 9000/PRO, ATI Radeon 9000,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800 (R420), ATI Radeon X800PRO (R420),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800SE (R420), ATI FireGL X3 (R420),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9800 (M18), ATI Radeon X800 SE (R420),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800XT (R420), ATI Radeon X800 VE (R420),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X850 (R480), ATI Radeon X850 XT (R480),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X850 SE (R480), ATI Radeon X850 PRO (R480),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X850 XT PE (R480), ATI Radeon Mobility M7,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility FireGL 7800 M7, ATI Radeon Mobility M6,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL Mobility 9000 (M9), ATI Radeon Mobility 9000 (M9),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9700 Pro, ATI Radeon 9700/9500Pro, ATI FireGL X1,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9800PRO, ATI Radeon 9800XT,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9600/9700 (M10/M11),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9600 (M10), ATI Radeon Mobility 9600 (M11),
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL Mobility T2 (M10), ATI FireGL Mobility T2e (M11),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon, ATI FireGL 8700/8800, ATI Radeon 8500, ATI Radeon 9100,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 7500, ATI Radeon VE/7000, ATI ES1000,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility X300 (M22), ATI Radeon Mobility X600 SE (M24C),
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL M22 GL, ATI Radeon X800 (R423), ATI Radeon X800PRO (R423),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800LE (R423), ATI Radeon X800SE (R423),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800 XTP (R430), ATI Radeon X800 XL (R430),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800 SE (R430), ATI Radeon X800 (R430),
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7100 (R423), ATI FireGL V5100 (R423),
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL unknown (R423), ATI Mobility FireGL V5000 (M26),
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X700 XL (M26), ATI Mobility Radeon X700 (M26),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X550XTX, ATI Radeon 9100 IGP (A5),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9100 IGP (U3), ATI Radeon XPRESS 200,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon XPRESS 200M, ATI Radeon 9250, ATI Radeon 9200,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon 9200SE, ATI FireMV 2200, ATI Radeon X300 (RV370),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X600 (RV370), ATI Radeon X550 (RV370),
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V3100 (RV370), ATI FireMV 2200 PCIE (RV370),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9200 (M9+), ATI Mobility Radeon X800 XT (M28),
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility FireGL V5100 (M28), ATI Mobility Radeon X800 (M28),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X850, ATI unknown Radeon / FireGL (R480),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X800XT (R423), ATI FireGL V5000 (RV410),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X700 XT (RV410), ATI Radeon X700 PRO (RV410),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X700 SE (RV410), ATI Radeon X700 (RV410),
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X1800, ATI Mobility Radeon X1800 XT,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X1800, ATI Mobility FireGL V7200,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7200, ATI FireGL V5300, ATI Mobility FireGL V7100,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7300, ATI FireGL V7350, ATI Radeon X1600, ATI RV505,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X1300/X1550, ATI Radeon X1550, ATI M54-GL,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X1400, ATI Radeon X1550 64-bit,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X1300, ATI Radeon X1300, ATI FireGL V3300,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V3350, ATI Mobility Radeon X1450,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X2300, ATI Mobility Radeon X1350,
Okt 07 13:35:50 lucy X[1277]:         ATI FireMV 2250, ATI Radeon X1650, ATI Mobility FireGL V5200,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X1600, ATI Radeon X1300 XT/X1600 Pro,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V3400, ATI Mobility FireGL V5250,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon X1700, ATI Mobility Radeon X1700 XT,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V5200, ATI Radeon X2300HD, ATI Mobility Radeon HD 2300,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon X1950, ATI Radeon X1900, ATI AMD Stream Processor,
Okt 07 13:35:50 lucy X[1277]:         ATI RV560, ATI Mobility Radeon X1900, ATI Radeon X1950 GT, ATI RV570,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7400, ATI Radeon 9100 PRO IGP,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon Mobility 9200 IGP, ATI Radeon X1200, ATI RS740,
Okt 07 13:35:50 lucy X[1277]:         ATI RS740M, ATI Radeon HD 2900 XT, ATI Radeon HD 2900 Pro,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 2900 GT, ATI FireGL V8650, ATI FireGL V8600,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7600, ATI Radeon 4800 Series, ATI Radeon HD 4870 x2,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 4850 x2, ATI FirePro V8750 (FireGL),
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro V7760 (FireGL), ATI Mobility RADEON HD 4850,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility RADEON HD 4850 X2, ATI FirePro RV770,
Okt 07 13:35:50 lucy X[1277]:         AMD FireStream 9270, AMD FireStream 9250, ATI FirePro V8700 (FireGL),
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility RADEON HD 4870, ATI Mobility RADEON M98,
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro M7750, ATI M98, ATI Mobility Radeon HD 4650,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon RV730 (AGP), ATI Mobility Radeon HD 4670,
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro M5750, ATI RV730XT [Radeon HD 4670], ATI RADEON E4600,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 4600 Series, ATI RV730 PRO [Radeon HD 4650],
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro V7750 (FireGL), ATI FirePro V5700 (FireGL),
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro V3750 (FireGL), ATI Mobility Radeon HD 4830,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 4850, ATI FirePro M7740, ATI RV740,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 4770, ATI Radeon HD 4700 Series, ATI RV610,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 2400 XT, ATI Radeon HD 2400 Pro,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 2400 PRO AGP, ATI FireGL V4000, ATI Radeon HD 2350,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 2400 XT, ATI Mobility Radeon HD 2400,
Okt 07 13:35:50 lucy X[1277]:         ATI RADEON E2400, ATI FireMV 2260, ATI RV670, ATI Radeon HD3870,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 3850, ATI Radeon HD3850,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 3850 X2, ATI Mobility Radeon HD 3870,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 3870 X2, ATI Radeon HD3870 X2,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V7700, ATI Radeon HD3690, AMD Firestream 9170,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 4550, ATI Radeon RV710, ATI Radeon HD 4350,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon 4300 Series, ATI Mobility Radeon 4500 Series,
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro RG220, ATI Mobility Radeon 4330, ATI RV630,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 2600, ATI Mobility Radeon HD 2600 XT,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 2600 XT AGP, ATI Radeon HD 2600 Pro AGP,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 2600 XT, ATI Radeon HD 2600 Pro, ATI Gemini RV630,
Okt 07 13:35:50 lucy X[1277]:         ATI Gemini Mobility Radeon HD 2600 XT, ATI FireGL V5600,
Okt 07 13:35:50 lucy X[1277]:         ATI FireGL V3600, ATI Radeon HD 2600 LE,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility FireGL Graphics Processor, ATI Radeon HD 3470,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 3430, ATI Mobility Radeon HD 3400 Series,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 3450, ATI Radeon HD 3430, ATI FirePro V3700,
Okt 07 13:35:50 lucy X[1277]:         ATI FireMV 2450, ATI Radeon HD 3600 Series, ATI Radeon HD 3650 AGP,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 3600 PRO, ATI Radeon HD 3600 XT,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 3650, ATI Mobility Radeon HD 3670,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility FireGL V5700, ATI Mobility FireGL V5725,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 3200 Graphics, ATI Radeon 3100 Graphics,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 3300 Graphics, ATI Radeon 3000 Graphics, SUMO, SUMO2,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 4200, ATI Radeon 4100, ATI Mobility Radeon HD 4200,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon 4100, ATI Radeon HD 4290, ATI Radeon HD 4250,
Okt 07 13:35:50 lucy X[1277]:         AMD Radeon HD 6310 Graphics, AMD Radeon HD 6250 Graphics,
Okt 07 13:35:50 lucy X[1277]:         AMD Radeon HD 6300 Series Graphics,
Okt 07 13:35:50 lucy X[1277]:         AMD Radeon HD 6200 Series Graphics, PALM, CYPRESS,
Okt 07 13:35:50 lucy X[1277]:         ATI FirePro (FireGL) Graphics Adapter, AMD Firestream 9370,
Okt 07 13:35:50 lucy X[1277]:         AMD Firestream 9350, ATI Radeon HD 5800 Series,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 5900 Series, ATI Mobility Radeon HD 5800 Series,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 5700 Series, ATI Radeon HD 6700 Series,
Okt 07 13:35:50 lucy X[1277]:         ATI Mobility Radeon HD 5000 Series, ATI Mobility Radeon HD 5570,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 5670, ATI Radeon HD 5570, ATI Radeon HD 5500 Series,
Okt 07 13:35:50 lucy X[1277]:         REDWOOD, ATI Mobility Radeon Graphics, CEDAR, ATI FirePro 2270,
Okt 07 13:35:50 lucy X[1277]:         ATI Radeon HD 5450, CAYMAN, AMD Radeon HD 6900 Series,
Okt 07 13:35:50 lucy X[1277]:         AMD Radeon HD 6900M Series, Mobility Radeon HD 6000 Series, BARTS,
Okt 07 13:35:50 lucy X[1277]:         AMD Radeon HD 6800 Series, AMD Radeon HD 6700 Series, TURKS, CAICOS,
Okt 07 13:35:50 lucy X[1277]:         ARUBA, TAHITI, PITCAIRN, VERDE, OLAND, HAINAN, BONAIRE, KABINI,
Okt 07 13:35:50 lucy X[1277]:         MULLINS, KAVERI, HAWAII
Okt 07 13:35:50 lucy X[1277]: (II) [KMS] Kernel modesetting enabled.
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Creating default Display subsection in Screen section
Okt 07 13:35:50 lucy X[1277]:         "Screen-ati[0]" for depth/fbbpp 24/32
Okt 07 13:35:50 lucy X[1277]: (==) RADEON(0): Depth 24, (--) framebuffer bpp 32
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Pixel depth = 24 bits stored in 4 bytes (32 bpp pixmaps)
Okt 07 13:35:50 lucy X[1277]: (==) RADEON(0): Default visual is TrueColor
Okt 07 13:35:50 lucy X[1277]: (==) RADEON(0): RGB weight 888
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Using 8 bits per RGB (8 bit DAC)
Okt 07 13:35:50 lucy X[1277]: (--) RADEON(0): Chipset: "PITCAIRN" (ChipID = 0x6810)
Okt 07 13:35:50 lucy X[1277]: (II) Loading sub module "fb"
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "fb"
Okt 07 13:35:50 lucy X[1277]: (II) Loading /nix/store/xr7lizkhfx7sn2h8s20f30kjxjrz9zyd-xorg-server-1.19.3/lib/xorg/modules/libfb.so
Okt 07 13:35:50 lucy X[1277]: (II) Module fb: vendor="X.Org Foundation"
Okt 07 13:35:50 lucy X[1277]:         compiled for 1.19.3, module version = 1.0.0
Okt 07 13:35:50 lucy X[1277]:         ABI class: X.Org ANSI C Emulation, version 0.4
Okt 07 13:35:50 lucy X[1277]: (II) Loading sub module "dri2"
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "dri2"
Okt 07 13:35:50 lucy X[1277]: (II) Module "dri2" already built-in
Okt 07 13:35:50 lucy X[1277]: (II) Loading sub module "glamoregl"
Okt 07 13:35:50 lucy X[1277]: (II) LoadModule: "glamoregl"
Okt 07 13:35:50 lucy X[1277]: (II) Loading /nix/store/xr7lizkhfx7sn2h8s20f30kjxjrz9zyd-xorg-server-1.19.3/lib/xorg/modules/libglamoregl.so
Okt 07 13:35:50 lucy X[1277]: (II) Module glamoregl: vendor="X.Org Foundation"
Okt 07 13:35:50 lucy X[1277]:         compiled for 1.19.3, module version = 1.0.0
Okt 07 13:35:50 lucy X[1277]:         ABI class: X.Org ANSI C Emulation, version 0.4
Okt 07 13:35:50 lucy X[1277]: (II) glamor: OpenGL accelerated X.org driver based.
Okt 07 13:35:50 lucy X[1277]: (II) glamor: EGL version 1.4 (DRI2):
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): glamor detected, initialising EGL layer.
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): KMS Color Tiling: enabled
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): KMS Color Tiling 2D: enabled
Okt 07 13:35:50 lucy X[1277]: (==) RADEON(0): TearFree property default: auto
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): KMS Pageflipping: enabled
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Output DisplayPort-0 has no monitor section
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Output HDMI-0 has no monitor section
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Output DVI-0 has no monitor section
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Output DVI-1 has no monitor section
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID for output DisplayPort-0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Manufacturer: BNQ  Model: 78a5  Serial#: 21573
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Year: 2014  Week: 38
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID Version: 1.3
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Digital Display Input
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Max Image Size [cm]: horiz.: 53  vert.: 30
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Gamma: 2.20
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): DPMS capabilities: Off
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported color encodings: RGB 4:4:4 YCrCb 4:4:4
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Default color space is primary color space
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): First detailed timing is preferred mode
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): redX: 0.643 redY: 0.339   greenX: 0.329 greenY: 0.624
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): blueX: 0.155 blueY: 0.048   whiteX: 0.313 whiteY: 0.329
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported established timings:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 720x400@70Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 640x480@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 640x480@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 800x600@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 800x600@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 832x624@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1024x768@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1024x768@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1280x1024@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1152x864@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Manufacturer's mask: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported standard timings:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #0: hsize: 1280  vsize 800  refresh: 60  vid: 129
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #1: hsize: 1280  vsize 720  refresh: 60  vid: 49281
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #2: hsize: 1280  vsize 1024  refresh: 60  vid: 32897
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #3: hsize: 1600  vsize 900  refresh: 60  vid: 49321
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #4: hsize: 1680  vsize 1050  refresh: 60  vid: 179
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #5: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported detailed timing:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): clock: 148.5 MHz   Image Size:  531 x 298 mm
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): h_active: 1920  h_sync: 2008  h_sync_end 2052 h_blank_end 2200 h_border: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): v_active: 1080  v_sync: 1084  v_sync_end 1089 v_blanking: 1125 v_border: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Serial No: V9E00789SL0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Ranges: V min: 50 V max: 76 Hz, H min: 30 H max: 83 kHz, PixClock max 175 MHz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Monitor name: BenQ GL2450
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID (in hex):
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         00ffffffffffff0009d1a57845540000
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         2618010380351e782eb7d5a456549f27
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         0c5054a56b80810081c08180a9c0b300
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         d1c001010101023a801871382d40582c
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         4500132a2100001e000000ff00563945
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         3030373839534c300a20000000fd0032
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         4c1e5311000a202020202020000000fc
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         0042656e5120474c323435300a200093
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Printing probed modes for output DisplayPort-0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz eP)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1680x1050"x59.9  119.00  1680 1728 1760 1840  1050 1053 1059 1080 +hsync -vsync (64.7 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1600x900"x60.0  108.00  1600 1624 1704 1800  900 901 904 1000 +hsync +vsync (60.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x1024"x75.0  135.00  1280 1296 1440 1688  1024 1025 1028 1066 +hsync +vsync (80.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x800"x59.9   71.00  1280 1328 1360 1440  800 803 809 823 +hsync -vsync (49.3 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1152x864"x75.0  108.00  1152 1216 1344 1600  864 865 868 900 +hsync +vsync (67.5 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x720"x60.0   74.25  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1024x768"x75.0   78.75  1024 1040 1136 1312  768 769 772 800 +hsync +vsync (60.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "832x624"x74.6   57.28  832 864 928 1152  624 625 628 667 -hsync -vsync (49.7 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "800x600"x75.0   49.50  800 816 896 1056  600 601 604 625 +hsync +vsync (46.9 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "640x480"x75.0   31.50  640 656 720 840  480 481 484 500 -hsync -vsync (37.5 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "720x400"x70.1   28.32  720 738 846 900  400 412 414 449 -hsync +vsync (31.5 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID for output HDMI-0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID for output DVI-0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Manufacturer: BNQ  Model: 78a5  Serial#: 21573
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Year: 2013  Week: 26
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID Version: 1.3
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Digital Display Input
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Max Image Size [cm]: horiz.: 53  vert.: 30
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Gamma: 2.20
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): DPMS capabilities: Off
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported color encodings: RGB 4:4:4 YCrCb 4:4:4
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Default color space is primary color space
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): First detailed timing is preferred mode
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): redX: 0.643 redY: 0.339   greenX: 0.329 greenY: 0.624
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): blueX: 0.155 blueY: 0.048   whiteX: 0.313 whiteY: 0.329
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported established timings:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 720x400@70Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 640x480@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 640x480@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 800x600@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 800x600@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 832x624@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1024x768@60Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1024x768@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1280x1024@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): 1152x864@75Hz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Manufacturer's mask: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported standard timings:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #0: hsize: 1280  vsize 800  refresh: 60  vid: 129
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #1: hsize: 1280  vsize 720  refresh: 60  vid: 49281
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #2: hsize: 1280  vsize 1024  refresh: 60  vid: 32897
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #3: hsize: 1600  vsize 900  refresh: 60  vid: 49321
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #4: hsize: 1680  vsize 1050  refresh: 60  vid: 179
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): #5: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Supported detailed timing:
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): clock: 148.5 MHz   Image Size:  531 x 298 mm
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): h_active: 1920  h_sync: 2008  h_sync_end 2052 h_blank_end 2200 h_border: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): v_active: 1080  v_sync: 1084  v_sync_end 1089 v_blanking: 1125 v_border: 0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Serial No: Y6D01398019
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Ranges: V min: 50 V max: 76 Hz, H min: 30 H max: 83 kHz, PixClock max 175 MHz
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Monitor name: BenQ GL2450
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): EDID (in hex):
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         00ffffffffffff0009d1a57845540000
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         1a17010380351e782eb7d5a456549f27
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         0c5054a56b80810081c08180a9c0b300
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         d1c001010101023a801871382d40582c
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         4500132a2100001e000000ff00593644
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         30313339383031390a20000000fd0032
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         4c1e5311000a202020202020000000fc
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0):         0042656e5120474c323435300a2000d9
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Printing probed modes for output DVI-0
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz eP)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1680x1050"x59.9  119.00  1680 1728 1760 1840  1050 1053 1059 1080 +hsync -vsync (64.7 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1600x900"x60.0  108.00  1600 1624 1704 1800  900 901 904 1000 +hsync +vsync (60.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x1024"x75.0  135.00  1280 1296 1440 1688  1024 1025 1028 1066 +hsync +vsync (80.0 kHz e)
Okt 07 13:35:50 lucy X[1277]: (II) RADEON(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)

[ some more lines from sddm, ipfs, ... other services ]

Okt 07 13:35:57 lucy systemd[1]: Started Name Service Cache Daemon.
Okt 07 13:35:57 lucy systemd[1]: Startup finished in 16.734s (kernel) + 15.938s (userspace) = 57.894s.
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 10000msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 10000msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 10082msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 10504msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 10504msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 10586msec
Okt 07 13:36:02 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 11008msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 11008msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 11090msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 11512msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 11512msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 11594msec
Okt 07 13:36:03 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 12016msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 12016msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 12098msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 12520msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 12520msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 12602msec
Okt 07 13:36:04 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:05 lucy dhcpcd[1461]: enp5s0: no IPv6 Routers available
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 13024msec
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 13024msec
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b3 last fence id 0x000000000000010e on ring 3)
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 13106msec
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:36:05 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 13528msec

( the above lines continue until hard-reset of the machine )
```

(the last line above is the last line of my log).

The other boot (system rebuild at aebdc892d6) has also

```
[...]
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: ring 4 stalled for more than 29661msec
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: ring 3 stalled for more than 29661msec
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x00000000000000b5 last fence id 0x0000000000000112 on ring 3)
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000005 last fence id 0x0000000000000013 on ring 4)
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: ring 0 stalled for more than 29734msec
Okt 07 13:39:57 lucy kernel: radeon 0000:01:00.0: GPU lockup (current fence id 0x0000000000000003 last fence id 0x0000000000000014 on ring 0)
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0: Saved 1215 dwords of commands on ring 0.
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0: GPU softreset: 0x000000ED
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS               = 0xA35A0028
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS_SE0           = 0x2D800000
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS_SE1           = 0x2D800000
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   SRBM_STATUS               = 0x20004EC0
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   SRBM_STATUS2              = 0x00000000
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_008674_CP_STALLED_STAT1 = 0x00000000
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_008678_CP_STALLED_STAT2 = 0x00010900
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_00867C_CP_BUSY_STAT     = 0x00408086
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_008680_CP_STAT          = 0x84038647
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_00D034_DMA_STATUS_REG   = 0x60C83146
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   R_00D834_DMA_STATUS_REG   = 0x60C83146
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   VM_CONTEXT1_PROTECTION_FAULT_ADDR   0x00000000
Okt 07 13:39:58 lucy kernel: radeon 0000:01:00.0:   VM_CONTEXT1_PROTECTION_FAULT_STATUS 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0: GRBM_SOFT_RESET=0x0000DDFF
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0: SRBM_SOFT_RESET=0x00108140
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS               = 0x00003028
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS_SE0           = 0x00000006
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   GRBM_STATUS_SE1           = 0x00000006
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   SRBM_STATUS               = 0x200008C0
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   SRBM_STATUS2              = 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_008674_CP_STALLED_STAT1 = 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_008678_CP_STALLED_STAT2 = 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_00867C_CP_BUSY_STAT     = 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_008680_CP_STAT          = 0x00000000
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_00D034_DMA_STATUS_REG   = 0x44C83D57
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0:   R_00D834_DMA_STATUS_REG   = 0x44C83D57
Okt 07 13:39:59 lucy kernel: radeon 0000:01:00.0: GPU reset succeeded, trying to resume
```

right before the hard-reset of the machine was triggered (the last line above is the last line of my log).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30188
