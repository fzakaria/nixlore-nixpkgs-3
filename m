From: "troilusc" <troilusc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 02 Oct 2017 08:03:12 +0000
Message-ID: <24711.c333466089@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-333466089
X-GitHub-Login: troilusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue, and can someone help?
```
[    62.984] 
X.Org X Server 1.19.3
Release Date: 2017-03-15
[    62.984] X Protocol Version 11, Revision 0
[    62.984] Build Operating System: Linux 4.9.19 x86_64 
[    62.984] Current Operating System: Linux nixos 4.9.52 #1-NixOS SMP Wed Sep 27 12:40:05 UTC 2017 x86_64
[    62.984] Kernel command line: BOOT_IMAGE=(hd1,gpt1)//kernels/8i1sk0wbwliz0rrpmcq19nm1xlyjn6zg-linux-4.9.52-bzImage systemConfig=/nix/store/2k91iyi24pk0chxaf1h05nsa2z023qcv-nixos-system-nixos-17.09.1448.c9724c6d10 init=/nix/store/2k91iyi24pk0chxaf1h05nsa2z023qcv-nixos-system-nixos-17.09.1448.c9724c6d10/init loglevel=4
[    62.984] Build Date: 26 September 2017  03:51:41AM
[    62.984]  
[    62.984] Current version of pixman: 0.34.0
[    62.984] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[    62.984] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[    62.984] (++) Log file: "/var/log/X.bumblebee.log", Time: Sun Oct  1 20:43:47 2017
[    62.985] (++) Using config file: "/nix/store/z42gphh7pdsrh81r80lq0cgkahh3kjq3-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nvidia"
[    62.985] (++) Using config directory: "/nix/store/z42gphh7pdsrh81r80lq0cgkahh3kjq3-bumblebee-3.2.1/etc/bumblebee/xorg.conf.d"
[    62.985] (==) Using system config directory "/nix/store/wqk4jv11yri02wxripamyp2bx70sdi6a-xorg-server-1.19.3/share/X11/xorg.conf.d"
[    62.985] (==) ServerLayout "Layout0"
[    62.985] (==) No screen section available. Using defaults.
[    62.985] (**) |-->Screen "Default Screen Section" (0)
[    62.985] (**) |   |-->Monitor "<default monitor>"
[    62.985] (==) No device specified for screen "Default Screen Section".
	Using the first device section listed.
[    62.985] (**) |   |-->Device "DiscreteNvidia"
[    62.985] (==) No monitor specified for screen "Default Screen Section".
	Using a default monitor configuration.
[    62.985] (**) Option "AutoAddDevices" "false"
[    62.985] (**) Option "AutoAddGPU" "false"
[    62.985] (**) Not automatically adding devices
[    62.985] (==) Automatically enabling devices
[    62.985] (**) Not automatically adding GPU devices
[    62.985] (==) Max clients allowed: 256, resource mask: 0x1fffff
[    62.985] (==) FontPath set to:
	
[    62.985] (++) ModulePath set to "/nix/store/n07rfpsifqibxcvmysvg8s1pshlg0g3z-nvidia-x11-384.90-4.9.52-bin/lib/xorg/modules,/nix/store/wqk4jv11yri02wxripamyp2bx70sdi6a-xorg-server-1.19.3/lib/xorg/modules"
[    62.985] (==) |-->Input Device "<default pointer>"
[    62.985] (==) |-->Input Device "<default keyboard>"
[    62.985] (==) The core pointer device wasn't specified explicitly in the layout.
	Using the default mouse configuration.
[    62.985] (==) The core keyboard device wasn't specified explicitly in the layout.
	Using the default keyboard configuration.
[    62.985] (II) Loader magic: 0x823d60
[    62.985] (II) Module ABI versions:
[    62.985] 	X.Org ANSI C Emulation: 0.4
[    62.985] 	X.Org Video Driver: 23.0
[    62.985] 	X.Org XInput driver : 24.1
[    62.985] 	X.Org Server Extension : 10.0
[    62.986] (--) using VT number 7

[    62.986] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[    62.986] (II) xfree86: Adding drm device (/dev/dri/card0)
[    62.986] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied
[    62.988] (--) PCI:*(0:1:0:0) 10de:0fe4:1025:079b rev 161, Mem @ 0xb2000000/16777216, 0xa0000000/268435456, 0xb0000000/33554432, I/O @ 0x00003000/128
[    62.988] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[    62.988] (II) LoadModule: "glx"
[    62.988] (II) Loading /nix/store/n07rfpsifqibxcvmysvg8s1pshlg0g3z-nvidia-x11-384.90-4.9.52-bin/lib/xorg/modules/extensions/libglx.so
[    63.033] (II) Module glx: vendor="NVIDIA Corporation"
[    63.033] 	compiled for 4.0.2, module version = 1.0.0
[    63.033] 	Module class: X.Org Server Extension
[    63.034] (II) NVIDIA GLX Module  384.90  Tue Sep 19 17:00:25 PDT 2017
[    63.034] (II) LoadModule: "nvidia"
[    63.034] (II) Loading /nix/store/n07rfpsifqibxcvmysvg8s1pshlg0g3z-nvidia-x11-384.90-4.9.52-bin/lib/xorg/modules/drivers/nvidia_drv.so
[    63.040] (II) Module nvidia: vendor="NVIDIA Corporation"
[    63.040] 	compiled for 4.0.2, module version = 1.0.0
[    63.040] 	Module class: X.Org Video Driver
[    63.041] (II) LoadModule: "mouse"
[    63.041] (WW) Warning, couldn't open module mouse
[    63.041] (II) UnloadModule: "mouse"
[    63.041] (II) Unloading mouse
[    63.041] (EE) Failed to load module "mouse" (module does not exist, 0)
[    63.041] (II) LoadModule: "kbd"
[    63.041] (WW) Warning, couldn't open module kbd
[    63.041] (II) UnloadModule: "kbd"
[    63.041] (II) Unloading kbd
[    63.041] (EE) Failed to load module "kbd" (module does not exist, 0)
[    63.041] (II) NVIDIA dlloader X Driver  384.90  Tue Sep 19 16:35:54 PDT 2017
[    63.041] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[    63.043] (II) Loading sub module "fb"
[    63.043] (II) LoadModule: "fb"
[    63.043] (II) Loading /nix/store/wqk4jv11yri02wxripamyp2bx70sdi6a-xorg-server-1.19.3/lib/xorg/modules/libfb.so
[    63.044] (II) Module fb: vendor="X.Org Foundation"
[    63.044] 	compiled for 1.19.3, module version = 1.0.0
[    63.044] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    63.044] (II) Loading sub module "wfb"
[    63.044] (II) LoadModule: "wfb"
[    63.044] (II) Loading /nix/store/wqk4jv11yri02wxripamyp2bx70sdi6a-xorg-server-1.19.3/lib/xorg/modules/libwfb.so
[    63.045] (II) Module wfb: vendor="X.Org Foundation"
[    63.045] 	compiled for 1.19.3, module version = 1.0.0
[    63.045] 	ABI class: X.Org ANSI C Emulation, version 0.4
[    63.045] (II) Loading sub module "ramdac"
[    63.045] (II) LoadModule: "ramdac"
[    63.045] (II) Module "ramdac" already built-in
[    63.048] (II) NVIDIA(0): Creating default Display subsection in Screen section
	"Default Screen Section" for depth/fbbpp 24/32
[    63.048] (==) NVIDIA(0): Depth 24, (==) framebuffer bpp 32
[    63.048] (==) NVIDIA(0): RGB weight 888
[    63.048] (==) NVIDIA(0): Default visual is TrueColor
[    63.048] (==) NVIDIA(0): Using gamma correction (1.0, 1.0, 1.0)
[    63.049] (**) NVIDIA(0): Option "ProbeAllGpus" "false"
[    63.049] (**) NVIDIA(0): Enabling 2D acceleration
[    63.053] (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA GPU at PCI:1:0:0.  Please
[    63.053] (EE) NVIDIA(GPU-0):     check your system's kernel log for additional error
[    63.053] (EE) NVIDIA(GPU-0):     messages and refer to Chapter 8: Common Problems in the
[    63.053] (EE) NVIDIA(GPU-0):     README for additional information.
[    63.053] (EE) NVIDIA(GPU-0): Failed to initialize the NVIDIA graphics device!
[    63.053] (EE) NVIDIA(0): Failing initialization of X screen 0
[    63.053] (II) UnloadModule: "nvidia"
[    63.053] (II) UnloadSubModule: "wfb"
[    63.053] (II) UnloadSubModule: "fb"
[    63.053] (EE) Screen(s) found, but none have a usable configuration.
[    63.053] (EE) 
Fatal server error:
[    63.053] (EE) no screens found(EE) 
[    63.053] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[    63.053] (EE) Please also check the log file at "/var/log/X.bumblebee.log" for additional information.
[    63.053] (EE) 
[    63.053] (EE) Server terminated with error (1). Closing log file.
```
