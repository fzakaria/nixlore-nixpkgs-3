From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Sat, 22 Feb 2020 17:46:37 +0000
Message-ID: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to start X with my new AMD Radeon RX 5700 XT GPU and the open source amdgpu driver. The X server is failing to detect the GPU.

I'm running nixpkgs master (d7266d00b29492bc286dd788d04c3dc4f07390cb) with `services.xserver.videoDrivers = [ "amdgpu" ]` and `boot.kernelPackages = pkgs.linuxPackages_latest` i.e. Linux 5.5.5 and `hardware.enableRedistributableFirmware = true`. I have the impression from #68809 that this would "just work" because all of the relevant tweaks have gone upstream in nixpkgs master by now - but obviously I am missing something.

### nixos config

Gist at https://gist.github.com/6acc7d93ee0f99059fc799e31e9bd46c

### X server log snippet
```
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (II) LoadModule: "amdgpu"
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (II) Loading /nix/store/hcdvxyzi1g1bx84cq46f4kwspmy40288-xf86-video-amdgpu-19.0.1/lib/xorg/modules/drivers/amdgpu_drv.so
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (II) Module amdgpu: vendor="X.Org Foundation"
Feb 22 18:24:39 interlaken xserver-wrapper[1299]:         compiled for 1.20.7, module version = 19.0.1
Feb 22 18:24:39 interlaken xserver-wrapper[1299]:         Module class: X.Org Video Driver
Feb 22 18:24:39 interlaken xserver-wrapper[1299]:         ABI class: X.Org Video Driver, version 24.1
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (II) AMDGPU: Driver for AMD Radeon:
Feb 22 18:24:39 interlaken xserver-wrapper[1299]:         All GPUs supported by the amdgpu kernel driver
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (II) AMDGPU(G0): [KMS] Kernel modesetting enabled.
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (EE) No devices detected.
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (EE)
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: Fatal server error:
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (EE) no screens found(EE)
Feb 22 18:24:39 interlaken xserver-wrapper[1299]: (EE)
```
### lspci snippet
```
84:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Device 731f (rev c1) (prog-if 00 [VGA controller])
        Subsystem: Advanced Micro Devices, Inc. [AMD/ATI] Device 0b36
        Flags: bus master, fast devsel, latency 0, IRQ 100, NUMA node 1
        Memory at e0000000 (64-bit, prefetchable) [size=256M]
        Memory at f0000000 (64-bit, prefetchable) [size=2M]
        I/O ports at f000 [size=256]
        Memory at fbc00000 (32-bit, non-prefetchable) [size=512K]
        Expansion ROM at fbc80000 [disabled] [size=128K]
        Capabilities: <access denied>
        Kernel driver in use: amdgpu
        Kernel modules: amdgpu
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80815
