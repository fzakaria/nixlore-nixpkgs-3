From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nouveau loaded with nvidia
Date: Mon, 18 Sep 2017 01:56:13 +0000
Message-ID: <29514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29514
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to get nvidia working on my laptop. I have added nvidia_x11 to my configuration.

### Steps to reproduce
```
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
```
## Technical details

the module appears to blacklist nouveau but the kernal log show it being loaded before nvidia.
```
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: VRAM: 2048 MiB
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: GART: 1048576 MiB
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: TMDS table version 2.0
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB version 4.0
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 03: 080153d6 0f220020
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 04: 08015392 00020020
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 05: 080143c6 0f220010
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 06: 08014382 00020010
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 10: 020273a6 0f220010
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB outp 11: 02027362 00020010
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 00: 00000040
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 01: 00001161
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 02: 00001231
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 03: 01000331
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 04: 01000446
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 05: 02000546
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 06: 00010631
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 07: 00010746
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 08: 00020846
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: DRM: DCB conn 09: 00000900
Sep 17 20:06:40 n1 kernel: [drm] Supports vblank timestamp caching Rev 2 (21.10.2013).
Sep 17 20:06:40 n1 kernel: [drm] Driver supports precise vblank timestamp query.
Sep 17 20:06:40 n1 kernel: nouveau 0000:01:00.0: hwmon_device_register() is deprecated. Please convert the driver to us
Sep 17 20:06:41 n1 kernel: nouveau 0000:01:00.0: DRM: MM: using COPY0 for buffer copies
Sep 17 20:06:41 n1 kernel: [drm] Cannot find any crtc or sizes - going 1024x768
Sep 17 20:06:41 n1 kernel: nouveau 0000:01:00.0: DRM: allocated 1024x768 fb: 0x60000, bo ffff9ef657961000
Sep 17 20:06:41 n1 kernel: Console: switching to colour frame buffer device 128x48
Sep 17 20:06:41 n1 kernel: nouveau 0000:01:00.0: fb0: nouveaufb frame buffer device
```
```
Sep 17 20:06:43 n1 kernel: nvidia: loading out-of-tree module taints kernel.
Sep 17 20:06:43 n1 kernel: nvidia: module license 'NVIDIA' taints kernel.
Sep 17 20:06:43 n1 kernel: Disabling lock debugging due to kernel taint
Sep 17 20:06:43 n1 kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 244
Sep 17 20:06:43 n1 kernel: NVRM: The NVIDIA probe routine was not called for 1 device(s).
Sep 17 20:06:43 n1 kernel: NVRM: This can occur when a driver such as: 
                           NVRM: nouveau, rivafb, nvidiafb or rivatv 
                           NVRM: was loaded and obtained ownership of the NVIDIA device(s).
Sep 17 20:06:43 n1 kernel: NVRM: Try unloading the conflicting kernel module (and/or
                           NVRM: reconfigure your kernel without the conflicting
                           NVRM: driver(s)), then try loading the NVIDIA kernel module
                           NVRM: again.
Sep 17 20:06:43 n1 kernel: NVRM: No NVIDIA graphics adapter probed!
Sep 17 20:06:43 n1 kernel: nvidia-nvlink: Unregistered the Nvlink Core, major device number 244
Sep 17 20:06:43 n1 kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 244
Sep 17 20:06:43 n1 kernel: NVRM: The NVIDIA probe routine was not called for 1 device(s).
Sep 17 20:06:43 n1 kernel: NVRM: This can occur when a driver such as: 
                           NVRM: nouveau, rivafb, nvidiafb or rivatv 
                           NVRM: was loaded and obtained ownership of the NVIDIA device(s).
Sep 17 20:06:43 n1 kernel: NVRM: Try unloading the conflicting kernel module (and/or
                           NVRM: reconfigure your kernel without the conflicting
                           NVRM: driver(s)), then try loading the NVIDIA kernel module
                           NVRM: again.
Sep 17 20:06:43 n1 kernel: NVRM: No NVIDIA graphics adapter probed!
```
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29514
