From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMDGPU driver doesn't work on Pitcairn GPU. [6.topic: nixos]
Date: Mon, 06 Nov 2017 02:48:56 +0000
Message-ID: <31301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31301
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The module fails to load even when added to the initrd (logs below), and trying to "make" the X Server use it breaks the display completely; even the virtual consoles become inaccessible if the xserver video driver is set to amdgpu.

### Steps to reproduce

add ` "amdgpu"` to `boot.initrd.availableKernelModules` in `/etc/nixos/hardware-configuration.conf`
(and, optionally, `services.xserver.videoDrivers = [ "amdgpu" ];' to `/etc/nixos/configuration.conf`)

## Technical details

* System: `17.09.1971.937ea32f1f (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `"17.09.1971.937ea32f1f"`
* Sandboxing enabled: `build-use-sandbox = false`

Currently I have `amdgpu` module in my initrd, but not "forced" for the x server (just no mention of it in `configuration.conf`); here is some potentially useful output:
````
$ dmesg | grep -E '(drm|amd)'
[    0.846878] [drm] Initialized
[    0.911003] [drm] amdgpu kernel modesetting enabled.
[    0.912143] [drm] initializing kernel modesetting (PITCAIRN 0x1002:0x6818 0x174B:0xE241 0x00).
[    0.912152] [drm] register mmio base: 0xFBE80000
[    0.912153] [drm] register mmio size: 262144
[    0.912720] [drm] GPU post is not needed
[    0.912721] [drm] Changing default dispclk from 600Mhz to 625Mhz
[    0.912886] amdgpu 0000:04:00.0: Direct firmware load for radeon/pitcairn_mc.bin failed with error -2
[    0.912888] amdgpu 0000:04:00.0: si_mc: Failed to load firmware "radeon/pitcairn_mc.bin"
[    0.912944] amdgpu 0000:04:00.0: Failed to load mc firmware!
[    0.913018] [drm:amdgpu_device_init [amdgpu]] *ERROR* sw_init of IP block <gmc_v6_0> failed -2
[    0.913071] amdgpu 0000:04:00.0: amdgpu_init failed
[    0.913117] amdgpu 0000:04:00.0: Fatal error during GPU init
[    0.913165] [drm] amdgpu: finishing device.
[    0.913556] amdgpu: probe of 0000:04:00.0 failed with error -2
[   11.380239] [drm] radeon kernel modesetting enabled.
[   11.811991] [drm] initializing kernel modesetting (PITCAIRN 0x1002:0x6818 0x174B:0xE241 0x00).
[   11.812007] [drm] register mmio base: 0xFBE80000
[   11.812008] [drm] register mmio size: 262144
[   11.812717] [drm] Detected VRAM RAM=2048M, BAR=256M
[   11.812718] [drm] RAM width 256bits DDR
[   11.812793] [drm] radeon: 2048M of VRAM memory ready
[   11.812794] [drm] radeon: 2048M of GTT memory ready.
[   11.812817] [drm] Loading pitcairn Microcode
[   12.186972] [drm] Internal thermal controller with fan control
[   12.187061] [drm] probing gen 2 caps for device 8086:340e = 3b3d02/0
[   12.197741] [drm] radeon: dpm initialized
[   12.395940] [drm] Found VCE firmware/feedback version 50.0.1 / 17!
[   12.395950] [drm] GART: num cpu pages 524288, num gpu pages 524288
[   12.397369] [drm] probing gen 2 caps for device 8086:340e = 3b3d02/0
[   12.397373] [drm] PCIE gen 2 link speeds already enabled
[   12.401680] [drm] PCIE GART of 2048M enabled (table at 0x00000000001D6000).
[   12.422594] [drm] Supports vblank timestamp caching Rev 2 (21.10.2013).
[   12.422595] [drm] Driver supports precise vblank timestamp query.
[   12.422658] [drm] radeon: irq initialized.
[   12.607731] [drm] ring test on 0 succeeded in 3 usecs
[   12.607737] [drm] ring test on 1 succeeded in 1 usecs
[   12.607741] [drm] ring test on 2 succeeded in 1 usecs
[   12.607752] [drm] ring test on 3 succeeded in 6 usecs
[   12.607762] [drm] ring test on 4 succeeded in 6 usecs
[   12.784908] [drm] ring test on 5 succeeded in 2 usecs
[   12.784914] [drm] UVD initialized successfully.
[   12.895027] [drm] ring test on 6 succeeded in 26 usecs
[   12.895039] [drm] ring test on 7 succeeded in 3 usecs
[   12.895040] [drm] VCE initialized successfully.
[   12.895373] [drm] ib test on ring 0 succeeded in 0 usecs
[   12.895464] [drm] ib test on ring 1 succeeded in 0 usecs
[   12.895589] [drm] ib test on ring 2 succeeded in 0 usecs
[   12.895626] [drm] ib test on ring 3 succeeded in 0 usecs
[   12.895660] [drm] ib test on ring 4 succeeded in 0 usecs
[   13.548003] [drm] ib test on ring 5 succeeded
[   14.052032] [drm] ib test on ring 6 succeeded
[   14.556016] [drm] ib test on ring 7 succeeded
[   14.556463] [drm] Radeon Display Connectors
[   14.556464] [drm] Connector 0:
[   14.556464] [drm]   DP-1
[   14.556464] [drm]   HPD4
[   14.556466] [drm]   DDC: 0x6530 0x6530 0x6534 0x6534 0x6538 0x6538 0x653c 0x653c
[   14.556466] [drm]   Encoders:
[   14.556466] [drm]     DFP1: INTERNAL_UNIPHY2
[   14.556467] [drm] Connector 1:
[   14.556467] [drm]   HDMI-A-1
[   14.556468] [drm]   HPD5
[   14.556468] [drm]   DDC: 0x6540 0x6540 0x6544 0x6544 0x6548 0x6548 0x654c 0x654c
[   14.556469] [drm]   Encoders:
[   14.556469] [drm]     DFP2: INTERNAL_UNIPHY2
[   14.556470] [drm] Connector 2:
[   14.556470] [drm]   DVI-I-1
[   14.556470] [drm]   HPD1
[   14.556471] [drm]   DDC: 0x6550 0x6550 0x6554 0x6554 0x6558 0x6558 0x655c 0x655c
[   14.556472] [drm]   Encoders:
[   14.556472] [drm]     DFP3: INTERNAL_UNIPHY1
[   14.556472] [drm] Connector 3:
[   14.556473] [drm]   DVI-I-2
[   14.556473] [drm]   HPD6
[   14.556474] [drm]   DDC: 0x6580 0x6580 0x6584 0x6584 0x6588 0x6588 0x658c 0x658c
[   14.556474] [drm]   Encoders:
[   14.556475] [drm]     DFP4: INTERNAL_UNIPHY
[   14.556475] [drm]     CRT1: INTERNAL_KLDSCP_DAC1
[   14.617761] [drm] fb mappable at 0xD05D8000
[   14.617762] [drm] vram apper at 0xD0000000
[   14.617762] [drm] size 5324800
[   14.617763] [drm] fb depth is 24
[   14.617763] [drm]    pitch is 5888
[   14.617922] fbcon: radeondrmfb (fb1) is primary device
[   14.784150] radeon 0000:04:00.0: fb1: radeondrmfb frame buffer device
[   14.789939] [drm] Initialized radeon 2.49.0 20080528 for 0000:04:00.0 on minor 0
$ 
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31301
