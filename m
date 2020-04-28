From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird graphical glitches
Date: Tue, 28 Apr 2020 14:02:38 +0000
Message-ID: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,

I don't exactly when this started (20.03 update?, compton->picom?) but I'm encountering a lot of graphical glitches, only on popups and menus.

Screenshots are worth a thousand words:
`notify-send hello`
![2020-04-28-153032_2048x1152_scrot](https://user-images.githubusercontent.com/9469313/80493563-dcf57f00-8965-11ea-812c-a831044b3110.png)

`A firefox menu`
![2020-04-28-153115_2048x1152_scrot](https://user-images.githubusercontent.com/9469313/80493567-de26ac00-8965-11ea-83e6-f41a6a48cdb4.png)

My graphic card is a `Radeon HD 6870`.
`lspci`
```
00:00.0 Host bridge: Advanced Micro Devices, Inc. [AMD/ATI] RD9x0/RX980 Host Bridge (rev 02)
00:00.2 IOMMU: Advanced Micro Devices, Inc. [AMD/ATI] RD890S/RD990 I/O Memory Management Unit (IOMMU)
00:02.0 PCI bridge: Advanced Micro Devices, Inc. [AMD/ATI] RD890/RD9x0/RX980 PCI to PCI bridge (PCI Express GFX port 0)
00:04.0 PCI bridge: Advanced Micro Devices, Inc. [AMD/ATI] RD890/RD9x0/RX980 PCI to PCI bridge (PCI Express GPP Port 0)
00:05.0 PCI bridge: Advanced Micro Devices, Inc. [AMD/ATI] RD890/RD9x0/RX980 PCI to PCI bridge (PCI Express GPP Port 1)
00:06.0 PCI bridge: Advanced Micro Devices, Inc. [AMD/ATI] RD890/RD9x0/RX980 PCI to PCI bridge (PCI Express GPP Port 2)
01:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Barts XT [Radeon HD 6870]
01:00.1 Audio device: Advanced Micro Devices, Inc. [AMD/ATI] Barts HDMI Audio [Radeon HD 6790/6850/6870 / 7720 OEM]
```
Looking at `lsmod` I can see `radeon` is loaded.

I believe my graphics card is compatible with `amdgpu` so I tried setting
`services.xserver.videoDrivers = [ "amdgpu" ];` but after rebooting, X11 doesn't start: `Failed to start X11 server`.

Here is an extract of `/var/log/X.0.log`:
```
[    14.477] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[    14.480] (--) PCI:*(1@0:0:0) 1002:6738:1682:3101 rev 0, Mem @ 0xd0000000/268435456, 0xfe920000/131072, I/O @ 0x0000e000/256, BIOS @ 0x????????/131072
[    14.480] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[    14.480] (II) "glx" will be loaded by default.
[    14.480] (II) LoadModule: "glx"
[    14.480] (II) Loading /nix/store/c6fs9jmj1j5lvmi8b216gc6qphfa3mbz-xorg-server-1.20.8/lib/xorg/modules/extensions/libglx.so
[    14.481] (II) Module glx: vendor="X.Org Foundation"
[    14.481] 	compiled for 1.20.8, module version = 1.0.0
[    14.481] 	ABI class: X.Org Server Extension, version 10.0
[    14.481] (II) LoadModule: "amdgpu"
[    14.482] (II) Loading /nix/store/ajjabcanpc021r0idrwp6yj5m47hk4xn-xf86-video-amdgpu-19.0.1/lib/xorg/modules/drivers/amdgpu_drv.so
[    14.482] (II) Module amdgpu: vendor="X.Org Foundation"
[    14.482] 	compiled for 1.20.8, module version = 19.0.1
[    14.482] 	Module class: X.Org Video Driver
[    14.482] 	ABI class: X.Org Video Driver, version 24.1
[    14.482] (II) AMDGPU: Driver for AMD Radeon:
	All GPUs supported by the amdgpu kernel driver
[    14.482] (II) AMDGPU(0): [KMS] drm report modesetting isn't supported.
[    14.482] (EE) Screen 0 deleted because of no matching config section.
[    14.482] (II) UnloadModule: "amdgpu"
[    14.482] (EE) Device(s) detected, but none match those in the config file.
[    14.482] (EE) 
Fatal server error:
[    14.482] (EE) no screens found(EE) 
[    14.482] (EE) 
Please consult the The X.Org Foundation support 
	at http://wiki.x.org
 for help. 
[    14.482] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[    14.483] (EE) 
[    14.485] (EE) Server terminated with error (1). Closing log file.
```
During my research, I found https://discourse.nixos.org/t/working-amdgpu-configurations/2305/11

However, he fixed it by upgrading his kernel. However, I'm currently at a more recent version that what fixed it for him:
`uname -a`:
```
Linux <hostname> 5.5.17 #1-NixOS SMP Mon Apr 13 11:16:42 UTC 2020 x86_64 GNU/Linux
```
`file -L /run/current-system/kernel`:
```
/run/current-system/kernel: Linux kernel x86 boot executable bzImage, version 5.5.17 (nixbld@localhost) #1-NixOS SMP Mon Apr 13 11:16:42 UTC 2020, RO-rootFS, swap_dev 0x4, Normal VGA
```
I'm not even sure moving to `amdgpu` would fix my glitching problem but I'm not sure how I can diagnose this issue.

Any help would be greatly appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86212
