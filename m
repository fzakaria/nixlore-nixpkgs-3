From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Wed, 16 Feb 2022 03:26:46 +0000
Message-ID: <80936.c1041058462@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1041058462
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# The Error
```
$ glxgears
Error: couldn't get an RGB, Double-buffered visual
```
```
$ glxinfo
name of display: localhost:10.0
Error: couldn't find RGB GLX visual or fbconfig
```

(Note: I am forwarding X11. I have tried with `ssh -X`, `ssh -Y`, `ssh -XY`, and `vglconnect`, all resulting in the above error)

# Upgrading to Unstable doesn't work
- `Linux 5.16.8 #1-NixOS SMP PREEMPT x86_64 GNU/Linux`
- `NVIDIA-SMI 510.39.01    Driver Version: 510.39.01    CUDA Version: 11.6`

Along with unstable with the details above, my previous configuration of stable with `Linux 5.15` and `CUDA Version: 11.4` also resulted in "The Error"

# A variety of changes to my configuration didn't work

For consistency with @j-steinbach's configuration, I changed
`services.xserver.videoDrivers = [ "intel" "nvidia" ];`
to
`services.xserver.videoDrivers = [ "nvidia" ];`

Which also resulted in "The Error"

Here are some relevant bits of my configuration:
```
services.xserver.videoDrivers = [ "intel" "nvidia" ]; # also fails with [ "nvidia" ]
boot.kernelModules = [ "nvidia-uvm" ]; # also fails with when unset
services.openssh.forwardX11 = true;  # also fails with false

# custom zfsUnstable with zfs-head-master and linux 5_16
hardware.nvidia.package = pkgs.zfsUnstable.latestCompatibleLinuxPackages.nvidia_x11_beta;  # also fails when unset
boot.kernelPackages = pkgs.zfsUnstable.latestCompatibleLinuxPackages
boot.initrd.availableKernelModules = [ "ehci_pci" "ahci" "isci" "usbhid" "usb_storage" "sd_mod" ];
```

Any thoughts on other settings I might be missing? Anything involving `hardware.opengl`? Mesa?

# NixGL doesn't make it work

```
nixGLNvidia-510.39.01 glxgears
Error: couldn't get an RGB, Double-buffered visual
```

# X forwarding when libGL ISN'T involved DOES work

`xmessage -center hello!` creates a window on my machine, however I still need to forward 3D graphics so this isn't a solution.

# `nouveau` drivers work fine

Worth mentioning `nouveau` drivers work fine and don't give "The Error". However I need CUDA so I must use `nvidia` drivers, therefore this isn't a solution.

# Debug Details

```
$ ldd $(which glxinfo)
	linux-vdso.so.1 (0x00007ffe5cfa6000)
	libGLEW.so.2.2 => /nix/store/h9bkqvrlvziwli0k7axiybxf0arln01i-glew-2.2.0/lib/libGLEW.so.2.2 (0x00007fc289c82000)
	libGLU.so.1 => /nix/store/04yj0nllw5bqzzlay5m6zzbmyw7csgnk-glu-9.0.2/lib/libGLU.so.1 (0x00007fc289c0e000)
	libGL.so.1 => /nix/store/5lzlfgrc37wqj400b4qgpaa6kc9d2wr1-libglvnd-1.4.0/lib/libGL.so.1 (0x00007fc289b80000)
	libm.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libm.so.6 (0x00007fc289a3f000)
	libX11.so.6 => /nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2/lib/libX11.so.6 (0x00007fc2898fa000)
	libXext.so.6 => /nix/store/a3yw11i2iskvr1zx2za4mwrj9sawq7hz-libXext-1.3.4/lib/libXext.so.6 (0x00007fc2898e3000)
	libpthread.so.0 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libpthread.so.0 (0x00007fc2898c3000)
	libc.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libc.so.6 (0x00007fc2896ed000)
	libSM.so.6 => /nix/store/f30jdkd21p3bayd6s2z3is7xfm4a43h9-libSM-1.2.3/lib/libSM.so.6 (0x00007fc2896e2000)
	libICE.so.6 => /nix/store/lmn5ybv6w9zsdk18sl37adlbvf9cm8c6-libICE-1.0.10/lib/libICE.so.6 (0x00007fc2896c4000)
	libstdc++.so.6 => /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/../lib64/libstdc++.so.6 (0x00007fc2894ed000)
	libgcc_s.so.1 => /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007fc2894d3000)
	libGLX.so.0 => /nix/store/5lzlfgrc37wqj400b4qgpaa6kc9d2wr1-libglvnd-1.4.0/lib/libGLX.so.0 (0x00007fc28949e000)
	libGLdispatch.so.0 => /nix/store/5lzlfgrc37wqj400b4qgpaa6kc9d2wr1-libglvnd-1.4.0/lib/libGLdispatch.so.0 (0x00007fc2893e5000)
	libdl.so.2 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libdl.so.2 (0x00007fc2893e0000)
	/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/ld-linux-x86-64.so.2 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib64/ld-linux-x86-64.so.2 (0x00007fc289d3f000)
	libxcb.so.1 => /nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14/lib/libxcb.so.1 (0x00007fc2893b2000)
	libuuid.so.1 => /nix/store/kx41yd3yyr9bwrsk85fhhx6qhavfwql6-util-linux-2.37.3-lib/lib/libuuid.so.1 (0x00007fc2893a9000)
	libXau.so.6 => /nix/store/x14h74lzrxk7j05pgqmba8yicb2bms6f-libXau-1.0.9/lib/libXau.so.6 (0x00007fc2893a4000)
	libXdmcp.so.6 => /nix/store/3ijd7iqmnwqvfyv4k8l5a8qw33agi1br-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007fc28939a000)
```
```
$ nix-store --query --references $(which glxinfo)
/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108
/nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2
/nix/store/pi2h6nky70gww75w05zq1ch9fmycrvvy-libGL-1.4.0
```
```
$ nix-store --query --references $(which nvidia-smi)
/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108
/nix/store/2mr45n3xcfsbvj6f9fl2s4v48chbhwy4-libdrm-2.4.109
/nix/store/n1h6395818hn30bi5dk31smjwvhwawax-libxcb-1.14
/nix/store/6pdb0rz2w2hsfsy66kwrbz67jd424wv7-libX11-1.7.2
/nix/store/a3yw11i2iskvr1zx2za4mwrj9sawq7hz-libXext-1.3.4
/nix/store/33gyg5fwgi7d76ybw5sdrcgs5jdhl4yk-libXrandr-1.5.2
/nix/store/4k40gdgf7ckimb3hlwywx76dj5435ack-libXv-1.0.11
/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib
/nix/store/pz2wx67gskw438ysws82nwk84whwd63d-wayland-1.20.0
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5
/nix/store/bqjh8dc6m5plswxrmmn9x4cpxrrw94lv-zlib-1.2.11
/nix/store/pi2h6nky70gww75w05zq1ch9fmycrvvy-libGL-1.4.0
/nix/store/1m06jadmgmzkqy0ry6sx9q0pkcbbkipv-nvidia-x11-510.47.03-5.10.99
```
```
$ ldd $(which nvidia-smi) 
	linux-vdso.so.1 (0x00007f1d13b33000)
	libpthread.so.0 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libpthread.so.0 (0x00007f1d13b0d000)
	libm.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libm.so.6 (0x00007f1d139cc000)
	libdl.so.2 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libdl.so.2 (0x00007f1d139c7000)
	libc.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libc.so.6 (0x00007f1d137ef000)
	librt.so.1 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/librt.so.1 (0x00007f1d137e4000)
	/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/ld-linux-x86-64.so.2 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib64/ld-linux-x86-64.so.2 (0x00007f1d13b35000)
```
```
$ sudo lshw -c display
  *-display                 
       physical id: 3
       bus info: pci@0000:09:03.0
       version: 0a
       width: 32 bits
       clock: 33MHz
       capabilities: pm bus_master cap_list rom
       configuration: driver=mgag200 latency=64 maxlatency=32 mingnt=16
       resources: irq:16 memory:dd000000-ddffffff memory:df800000-df803fff memory:df000000-df7fffff memory:c0000-dffff
  *-display
       physical id: 0
       bus info: pci@0000:83:00.0
       version: a1
       width: 64 bits
       clock: 33MHz
       capabilities: pm msi pciexpress bus_master cap_list rom
       configuration: driver=nvidia latency=0
       resources: irq:69 memory:fa000000-faffffff memory:e0000000-efffffff memory:f0000000-f1ffffff ioport:d000(size=128) memory:fb000000-fb07ffff
```
```
$ modinfo nvidia
filename:       /run/booted-system/kernel-modules/lib/modules/5.16.8/misc/nvidia.ko
firmware:       nvidia/510.39.01/gsp.bin
alias:          char-major-195-*
version:        510.39.01
supported:      external
license:        NVIDIA
srcversion:     70CDF5F4E6A9B189699C5B8
alias:          pci:v000010DEd*sv*sd*bc06sc80i00*
alias:          pci:v000010DEd*sv*sd*bc03sc02i00*
alias:          pci:v000010DEd*sv*sd*bc03sc00i00*
depends:        i2c-core,drm
retpoline:      Y
name:           nvidia
vermagic:       5.16.8 SMP preempt mod_unload 
parm:           NvSwitchRegDwords:NvSwitch regkey (charp)
parm:           NvSwitchBlacklist:NvSwitchBlacklist=uuid[,uuid...] (charp)
parm:           NVreg_ResmanDebugLevel:int
parm:           NVreg_RmLogonRC:int
parm:           NVreg_ModifyDeviceFiles:int
parm:           NVreg_DeviceFileUID:int
parm:           NVreg_DeviceFileGID:int
parm:           NVreg_DeviceFileMode:int
parm:           NVreg_InitializeSystemMemoryAllocations:int
parm:           NVreg_UsePageAttributeTable:int
parm:           NVreg_RegisterForACPIEvents:int
parm:           NVreg_EnablePCIeGen3:int
parm:           NVreg_EnableMSI:int
parm:           NVreg_TCEBypassMode:int
parm:           NVreg_EnableStreamMemOPs:int
parm:           NVreg_RestrictProfilingToAdminUsers:int
parm:           NVreg_PreserveVideoMemoryAllocations:int
parm:           NVreg_EnableS0ixPowerManagement:int
parm:           NVreg_S0ixPowerManagementVideoMemoryThreshold:int
parm:           NVreg_DynamicPowerManagement:int
parm:           NVreg_DynamicPowerManagementVideoMemoryThreshold:int
parm:           NVreg_EnableGpuFirmware:int
parm:           NVreg_EnableUserNUMAManagement:int
parm:           NVreg_MemoryPoolSize:int
parm:           NVreg_KMallocHeapMaxSize:int
parm:           NVreg_VMallocHeapMaxSize:int
parm:           NVreg_IgnoreMMIOCheck:int
parm:           NVreg_NvLinkDisable:int
parm:           NVreg_EnablePCIERelaxedOrderingMode:int
parm:           NVreg_RegisterPCIDriver:int
parm:           NVreg_EnableDbgBreakpoint:int
parm:           NVreg_RegistryDwords:charp
parm:           NVreg_RegistryDwordsPerDevice:charp
parm:           NVreg_RmMsg:charp
parm:           NVreg_GpuBlacklist:charp
parm:           NVreg_TemporaryFilePath:charp
parm:           NVreg_ExcludedGpus:charp
parm:           rm_firmware_active:charp
```
