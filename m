From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Sat, 18 May 2019 03:26:51 +0000
Message-ID: <60100.c493644424@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493644424
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried sddm.

![image](https://user-images.githubusercontent.com/24027/57963969-e1fb2300-78fa-11e9-8f9b-8826bff787ab.png)

"GNOME" was with x11.

"GNOME (wayland)" didn't start. I think the screen went black and I got back to sddm.

Here's my display log. I rebooted and tried to log in once with wayland. Right after I went to a terminal (ctrl+shift+f3 or something like that) and saved the log.
```
mai 17 23:20:53 nixos systemd[1]: Starting X11 Server...
mai 17 23:20:53 nixos systemd[1]: Started X11 Server.
mai 17 23:20:53 nixos sddm[853]: Initializing...
mai 17 23:20:53 nixos sddm[853]: Starting...
mai 17 23:20:53 nixos sddm[853]: Logind interface found
mai 17 23:20:53 nixos sddm[853]: Adding new display on vt 7 ...
mai 17 23:20:53 nixos sddm[853]: Loading theme configuration from ""
mai 17 23:20:53 nixos sddm[853]: Display server starting...
mai 17 23:20:53 nixos sddm[853]: Running: /nix/store/ll491467j2727nxppwbp39bbw97dj4fz-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{4385ef0f-5934-43b9-9135-9438275b1f4a} -background none -noreset -displayfd 18 -seat seat0 vt7
mai 17 23:20:53 nixos X[864]: X.Org X Server 1.20.4
mai 17 23:20:53 nixos X[864]: X Protocol Version 11, Revision 0
mai 17 23:20:53 nixos X[864]: Build Operating System: Linux 4.9.75-rc1 x86_64
mai 17 23:20:53 nixos X[864]: Current Operating System: Linux nixos 4.19.37 #1-NixOS SMP Sat Apr 27 07:36:41 UTC 2019 x86_64
mai 17 23:20:53 nixos X[864]: Kernel command line: initrd=\efi\nixos\1fzxg0j9nqm6xbdxb94nq9aw546dsc90-initrd-linux-4.19.37-initrd.efi systemConfig=/nix/store/qs7mqmbh888d5z1gn1qcmrm65k9fhvkl-nixos-system-nixos-19.09.git.35f1250 init=/nix/store/qs7mqmbh888d5z1gn1qcmrm65k9fhvkl-nixos-system-nixos-19.09.git.35f1250/init loglevel=4
mai 17 23:20:53 nixos X[864]: Build Date: 26 February 2019  07:29:26PM
mai 17 23:20:53 nixos X[864]:  
mai 17 23:20:53 nixos X[864]: Current version of pixman: 0.38.0
mai 17 23:20:53 nixos X[864]:         Before reporting problems, check http://wiki.x.org
mai 17 23:20:53 nixos X[864]:         to make sure that you have the latest version.
mai 17 23:20:53 nixos X[864]: Markers: (--) probed, (**) from config file, (==) default setting,
mai 17 23:20:53 nixos X[864]:         (++) from command line, (!!) notice, (II) informational,
mai 17 23:20:53 nixos X[864]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
mai 17 23:20:53 nixos X[864]: (++) Log file: "/dev/null", Time: Fri May 17 23:20:53 2019
mai 17 23:20:53 nixos X[864]: (++) Using config file: "/nix/store/k0w19gzrcchg4nbm0irmfdxlrzs1lhwd-xserver.conf"
mai 17 23:20:53 nixos X[864]: (==) Using config directory: "/etc/X11/xorg.conf.d"
mai 17 23:20:53 nixos X[864]: (==) Using system config directory "/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/share/X11/xorg.conf.d"
mai 17 23:20:53 nixos X[864]: (==) ServerLayout "Layout[all]"
mai 17 23:20:53 nixos X[864]: (**) |-->Screen "Screen-nvidia[0]" (0)
mai 17 23:20:53 nixos X[864]: (**) |   |-->Monitor "<default monitor>"
mai 17 23:20:53 nixos X[864]: (**) |   |-->Device "Device-nvidia[0]"
mai 17 23:20:53 nixos X[864]: (==) No monitor specified for screen "Screen-nvidia[0]".
mai 17 23:20:53 nixos X[864]:         Using a default monitor configuration.
mai 17 23:20:53 nixos X[864]: (**) Option "DontZap" "on"
mai 17 23:20:53 nixos X[864]: (**) Option "AllowMouseOpenFail" "on"
mai 17 23:20:53 nixos X[864]: (==) Automatically adding devices
mai 17 23:20:53 nixos X[864]: (==) Automatically enabling devices
mai 17 23:20:53 nixos X[864]: (==) Automatically adding GPU devices
mai 17 23:20:53 nixos X[864]: (==) Max clients allowed: 256, resource mask: 0x1fffff
mai 17 23:20:53 nixos X[864]: (**) FontPath set to:
mai 17 23:20:53 nixos X[864]:         /nix/store/yxhhidjwnrgn05pbki2xxv68lw9mzvdw-terminus-font-4.47/share/fonts/terminus,
mai 17 23:20:53 nixos X[864]:         /nix/store/qvqx561q2dch6z815sdxwzxqxr29p6vq-proggyfonts-0.1/share/fonts/misc,
mai 17 23:20:53 nixos X[864]:         /nix/store/qvqx561q2dch6z815sdxwzxqxr29p6vq-proggyfonts-0.1/share/fonts/truetype,
mai 17 23:20:53 nixos X[864]:         /nix/store/h7kmd1pzn9c5k2xdw264sqiqskkijyz5-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:20:53 nixos X[864]:         /nix/store/k85zhsv5ibcqxcx8a2jjwrpxlfab3kx0-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
mai 17 23:20:53 nixos X[864]:         /nix/store/vxk7zjrhblwvpfqw4v8z0bl44k4barhw-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:20:53 nixos X[864]:         /nix/store/x56bg5lcx1k6ff4qirvb9p8zhmijj61x-font-misc-misc-1.1.2/lib/X11/fonts/misc,
mai 17 23:20:53 nixos X[864]:         /nix/store/vjyalw5m9i72qxx1mj5rznnlnf98sw59-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
mai 17 23:20:53 nixos X[864]:         /nix/store/bsmby1zz15h41s4iiabb2hgzb8ph8asl-unifont-12.0.01/share/fonts,
mai 17 23:20:53 nixos X[864]:         /nix/store/ay4fyl10rhr1alg41dvn0bps2wjdfrw4-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:20:53 nixos X[864]:         /nix/store/wid5z6zi05xcsl0hr7nbl7mgxylpv1ni-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
mai 17 23:20:53 nixos X[864]: (**) ModulePath set to "/nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/extensions,/nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/drivers,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/extensions,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/drivers,/nix/store/q3bjdgpyv1cvwxgrzarv04ragiv3c6rg-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/pa62hcac22ni8q49s8prxm5mcggvbliq-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
mai 17 23:20:53 nixos X[864]: (II) The server relies on udev to provide the list of input devices.
mai 17 23:20:53 nixos X[864]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
mai 17 23:20:53 nixos X[864]: (II) Loader magic: 0x623d40
mai 17 23:20:53 nixos X[864]: (II) Module ABI versions:
mai 17 23:20:53 nixos X[864]:         X.Org ANSI C Emulation: 0.4
mai 17 23:20:53 nixos X[864]:         X.Org Video Driver: 24.0
mai 17 23:20:53 nixos X[864]:         X.Org XInput driver : 24.1
mai 17 23:20:53 nixos X[864]:         X.Org Server Extension : 10.0
mai 17 23:20:53 nixos X[864]: (++) using VT number 7
mai 17 23:20:53 nixos X[864]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
mai 17 23:20:53 nixos X[864]: (II) xfree86: Adding drm device (/dev/dri/card0)
mai 17 23:20:53 nixos X[864]: (--) PCI:*(1@0:0:0) 10de:1183:10de:1000 rev 161, Mem @ 0xf6000000/16777216, 0xe8000000/134217728, 0xf0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/131072
mai 17 23:20:53 nixos X[864]: (II) Open ACPI successful (/var/run/acpid.socket)
mai 17 23:20:53 nixos X[864]: (II) "glx" will be loaded by default.
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "glx"
mai 17 23:20:53 nixos X[864]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/extensions/libglx.so
mai 17 23:20:53 nixos X[864]: (II) Module glx: vendor="X.Org Foundation"
mai 17 23:20:53 nixos X[864]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:20:53 nixos X[864]:         ABI class: X.Org Server Extension, version 10.0
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "nvidia"
mai 17 23:20:53 nixos X[864]: (II) Loading /nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/drivers/nvidia_drv.so
mai 17 23:20:53 nixos X[864]: (II) Module nvidia: vendor="NVIDIA Corporation"
mai 17 23:20:53 nixos X[864]:         compiled for 4.0.2, module version = 1.0.0
mai 17 23:20:53 nixos X[864]:         Module class: X.Org Video Driver
mai 17 23:20:53 nixos X[864]: (II) NVIDIA dlloader X Driver  418.56  Fri Mar 15 12:37:35 CDT 2019
mai 17 23:20:53 nixos X[864]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
mai 17 23:20:53 nixos X[864]: (II) Loading sub module "fb"
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "fb"
mai 17 23:20:53 nixos X[864]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/libfb.so
mai 17 23:20:53 nixos X[864]: (II) Module fb: vendor="X.Org Foundation"
mai 17 23:20:53 nixos X[864]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:20:53 nixos X[864]:         ABI class: X.Org ANSI C Emulation, version 0.4
mai 17 23:20:53 nixos X[864]: (II) Loading sub module "wfb"
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "wfb"
mai 17 23:20:53 nixos X[864]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/libwfb.so
mai 17 23:20:53 nixos X[864]: (II) Module wfb: vendor="X.Org Foundation"
mai 17 23:20:53 nixos X[864]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:20:53 nixos X[864]:         ABI class: X.Org ANSI C Emulation, version 0.4
mai 17 23:20:53 nixos X[864]: (II) Loading sub module "ramdac"
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "ramdac"
mai 17 23:20:53 nixos X[864]: (II) Module "ramdac" already built-in
mai 17 23:20:53 nixos X[864]: (II) NVIDIA(0): Creating default Display subsection in Screen section
mai 17 23:20:53 nixos X[864]:         "Screen-nvidia[0]" for depth/fbbpp 24/32
mai 17 23:20:53 nixos X[864]: (==) NVIDIA(0): Depth 24, (==) framebuffer bpp 32
mai 17 23:20:53 nixos X[864]: (==) NVIDIA(0): RGB weight 888
mai 17 23:20:53 nixos X[864]: (==) NVIDIA(0): Default visual is TrueColor
mai 17 23:20:53 nixos X[864]: (==) NVIDIA(0): Using gamma correction (1.0, 1.0, 1.0)
mai 17 23:20:53 nixos X[864]: (**) NVIDIA(0): Enabling 2D acceleration
mai 17 23:20:53 nixos X[864]: (II) Loading sub module "glxserver_nvidia"
mai 17 23:20:53 nixos X[864]: (II) LoadModule: "glxserver_nvidia"
mai 17 23:20:53 nixos X[864]: (II) Loading /nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/extensions/libglxserver_nvidia.so
mai 17 23:20:53 nixos X[864]: (II) Module glxserver_nvidia: vendor="NVIDIA Corporation"
mai 17 23:20:53 nixos X[864]:         compiled for 4.0.2, module version = 1.0.0
mai 17 23:20:53 nixos X[864]:         Module class: X.Org Server Extension
mai 17 23:20:53 nixos X[864]: (II) NVIDIA GLX Module  418.56  Fri Mar 15 12:36:35 CDT 2019
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0): Valid display device(s) on GPU-0 at PCI:1:0:0
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     CRT-0
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     DFP-0 (boot)
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     DFP-1
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     DFP-2
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     DFP-3
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     DFP-4
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): NVIDIA GPU GeForce GTX 660 Ti (GK104) at PCI:1:0:0 (GPU-0)
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0): Memory: 2097152 kBytes
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0): VideoBIOS: 80.04.4b.00.0f
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): Detected PCI Express Link width: 16X
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): CRT-0: disconnected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): connected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): Internal TMDS
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): 330.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-1: disconnected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-1: Internal TMDS
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-1: 165.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-2: disconnected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-2: Internal TMDS
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-2: 165.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-3: disconnected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-3: Internal TMDS
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-3: 330.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-4: disconnected
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-4: Internal DisplayPort
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0): DFP-4: 960.0 MHz maximum pixel clock
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(GPU-0):
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0):
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0): No modes were requested; the default mode "nvidia-auto-select"
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0):     will be used as the requested mode.
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0):
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): Validated MetaModes:
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0):     "DFP-0:nvidia-auto-select"
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): Virtual screen size determined to be 1920 x 1080
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0): DPI set to (92, 91); computed from "UseEdidDpi" X config
mai 17 23:20:54 nixos X[864]: (--) NVIDIA(0):     option
mai 17 23:20:54 nixos X[864]: (II) NVIDIA: Using 6144.00 MB of virtual memory for indirect memory
mai 17 23:20:54 nixos X[864]: (II) NVIDIA:     access.
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): Setting mode "DFP-0:nvidia-auto-select"
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0): Disabling shared memory pixmaps
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0): Backing store enabled
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0): Silken mouse enabled
mai 17 23:20:54 nixos X[864]: (==) NVIDIA(0): DPMS enabled
mai 17 23:20:54 nixos X[864]: (WW) NVIDIA(0): Option "RandRRotation" is not used
mai 17 23:20:54 nixos X[864]: (II) Loading sub module "dri2"
mai 17 23:20:54 nixos X[864]: (II) LoadModule: "dri2"
mai 17 23:20:54 nixos X[864]: (II) Module "dri2" already built-in
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): [DRI2] Setup complete
mai 17 23:20:54 nixos X[864]: (II) NVIDIA(0): [DRI2]   VDPAU driver: nvidia
mai 17 23:20:54 nixos X[864]: (II) Initializing extension Generic Event Extension
mai 17 23:20:54 nixos X[864]: (II) Initializing extension SHAPE
mai 17 23:20:54 nixos X[864]: (II) Initializing extension MIT-SHM
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XInputExtension
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XTEST
mai 17 23:20:54 nixos X[864]: (II) Initializing extension BIG-REQUESTS
mai 17 23:20:54 nixos X[864]: (II) Initializing extension SYNC
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XKEYBOARD
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XC-MISC
mai 17 23:20:54 nixos X[864]: (II) Initializing extension SECURITY
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XFIXES
mai 17 23:20:54 nixos X[864]: (II) Initializing extension RENDER
mai 17 23:20:54 nixos X[864]: (II) Initializing extension RANDR
mai 17 23:20:54 nixos X[864]: (II) Initializing extension COMPOSITE
mai 17 23:20:54 nixos X[864]: (II) Initializing extension DAMAGE
mai 17 23:20:54 nixos X[864]: (II) Initializing extension MIT-SCREEN-SAVER
mai 17 23:20:54 nixos X[864]: (II) Initializing extension DOUBLE-BUFFER
mai 17 23:20:54 nixos X[864]: (II) Initializing extension RECORD
mai 17 23:20:54 nixos X[864]: (II) Initializing extension DPMS
mai 17 23:20:54 nixos X[864]: (II) Initializing extension Present
mai 17 23:20:54 nixos X[864]: (II) Initializing extension DRI3
mai 17 23:20:54 nixos X[864]: (II) Initializing extension X-Resource
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XVideo
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XVideo-MotionCompensation
mai 17 23:20:54 nixos X[864]: (II) Initializing extension GLX
mai 17 23:20:54 nixos X[864]: (II) Initializing extension GLX
mai 17 23:20:54 nixos X[864]: (II) Indirect GLX disabled.
mai 17 23:20:54 nixos X[864]: (II) GLX: Another vendor is already registered for screen 0
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XFree86-VidModeExtension
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XFree86-DGA
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XFree86-DRI
mai 17 23:20:54 nixos X[864]: (II) Initializing extension DRI2
mai 17 23:20:54 nixos X[864]: (II) Initializing extension NV-GLX
mai 17 23:20:54 nixos X[864]: (II) Initializing extension NV-CONTROL
mai 17 23:20:54 nixos X[864]: (II) Initializing extension XINERAMA
mai 17 23:20:54 nixos X[864]: The XKEYBOARD keymap compiler (xkbcomp) reports:
mai 17 23:20:54 nixos X[864]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
mai 17 23:20:54 nixos X[864]: >                   X11 cannot support keycodes above 255.
mai 17 23:20:54 nixos X[864]: >                   This warning only shows for the first high keycode.
mai 17 23:20:54 nixos X[864]: Errors from xkbcomp are not fatal to the X server
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Power Button (/dev/input/event1)
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) LoadModule: "libinput"
mai 17 23:20:54 nixos X[864]: (II) Loading /nix/store/pa62hcac22ni8q49s8prxm5mcggvbliq-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so
mai 17 23:20:54 nixos X[864]: (II) Module libinput: vendor="X.Org Foundation"
mai 17 23:20:54 nixos X[864]:         compiled for 1.20.4, module version = 0.28.2
mai 17 23:20:54 nixos X[864]:         Module class: X.Org XInput Driver
mai 17 23:20:54 nixos X[864]:         ABI class: X.Org XInput driver, version 24.1
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Power Button'
mai 17 23:20:54 nixos X[864]: (**) Power Button: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event1"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event1  - Power Button: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event1  - Power Button: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event1  - Power Button: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input1/event1"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: The XKEYBOARD keymap compiler (xkbcomp) reports:
mai 17 23:20:54 nixos X[864]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
mai 17 23:20:54 nixos X[864]: >                   X11 cannot support keycodes above 255.
mai 17 23:20:54 nixos X[864]: >                   This warning only shows for the first high keycode.
mai 17 23:20:54 nixos X[864]: Errors from xkbcomp are not fatal to the X server
mai 17 23:20:54 nixos X[864]: (II) event1  - Power Button: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event1  - Power Button: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Power Button (/dev/input/event0)
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Power Button: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Power Button'
mai 17 23:20:54 nixos X[864]: (**) Power Button: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event0"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event0  - Power Button: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event0  - Power Button: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event0  - Power Button: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input0/event0"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 7)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event0  - Power Button: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event0  - Power Button: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=3 (/dev/input/event13)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=7 (/dev/input/event15)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=8 (/dev/input/event17)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=9 (/dev/input/event19)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Front Mic (/dev/input/event2)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Rear Mic (/dev/input/event3)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Line (/dev/input/event4)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Line Out Front (/dev/input/event5)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Line Out Surround (/dev/input/event6)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Line Out CLFE (/dev/input/event7)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Line Out Side (/dev/input/event8)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device HDA Intel PCH Front Headphone (/dev/input/event9)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event11)
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: Applying InputClass "evdev pointer catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: Applying InputClass "libinput pointer catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event11"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: is tagged by udev as: Mouse
mai 17 23:20:54 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: device is a pointer
mai 17 23:20:54 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.0/0003:1532:005C.0001/input/input11/event11"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite" (type: MOUSE, id 8)
mai 17 23:20:54 nixos X[864]: (**) Option "AccelerationScheme" "none"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: (accel) selected scheme none/0
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: (accel) acceleration factor: 2.000
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: (accel) acceleration threshold: 4
mai 17 23:20:54 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: is tagged by udev as: Mouse
mai 17 23:20:54 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: device is a pointer
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/mouse0)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite Keyboard (/dev/input/event12)
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Keyboard'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Keyboard: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event12"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input12/event12"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Keyboard" (type: KEYBOARD, id 9)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite Consumer Control (/dev/input/event14)
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Consumer Control'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event14"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device removed
mai 17 23:20:54 nixos X[864]: (II) libinput: Razer Razer DeathAdder Elite Consumer Control: needs a virtual subdevice
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input13/event14"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Consumer Control" (type: MOUSE, id 10)
mai 17 23:20:54 nixos X[864]: (**) Option "AccelerationScheme" "none"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) selected scheme none/0
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) acceleration factor: 2.000
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) acceleration threshold: 4
mai 17 23:20:54 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite System Control (/dev/input/event16)
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite System Control'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite System Control: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event16"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input14/event16"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite System Control" (type: KEYBOARD, id 11)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event18)
mai 17 23:20:54 nixos X[864]: (II) No input driver specified, ignoring this device.
mai 17 23:20:54 nixos X[864]: (II) This device may have been added with another device file.
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event20)
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event20"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.2/0003:1532:005C.0003/input/input20/event20"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite" (type: KEYBOARD, id 12)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Microsoft Comfort Curve Keyboard 3000 (/dev/input/event21)
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event21"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.0/0003:045E:0780.0004/input/input21/event21"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: KEYBOARD, id 13)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Microsoft Comfort Curve Keyboard 3000 (/dev/input/event22)
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event22"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:20:54 nixos X[864]: (II) libinput: Microsoft Comfort Curve Keyboard 3000: needs a virtual subdevice
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.1/0003:045E:0780.0005/input/input22/event22"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: MOUSE, id 14)
mai 17 23:20:54 nixos X[864]: (**) Option "AccelerationScheme" "none"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) selected scheme none/0
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) acceleration factor: 2.000
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) acceleration threshold: 4
mai 17 23:20:54 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) config/udev: Adding input device Eee PC WMI hotkeys (/dev/input/event10)
mai 17 23:20:54 nixos X[864]: (**) Eee PC WMI hotkeys: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Eee PC WMI hotkeys: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Eee PC WMI hotkeys: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Eee PC WMI hotkeys'
mai 17 23:20:54 nixos X[864]: (**) Eee PC WMI hotkeys: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event10"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "server/udev"
mai 17 23:20:54 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: device is a keyboard
mai 17 23:20:54 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: device removed
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/platform/eeepc-wmi/input/input10/event10"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Eee PC WMI hotkeys" (type: KEYBOARD, id 15)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: is tagged by udev as: Keyboard
mai 17 23:20:54 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: device is a keyboard
mai 17 23:20:54 nixos sddm[853]: Setting default cursor
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Consumer Control'
mai 17 23:20:54 nixos X[864]: (**) Razer Razer DeathAdder Elite Consumer Control: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event14"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "_driver/libinput"
mai 17 23:20:54 nixos X[864]: (II) libinput: Razer Razer DeathAdder Elite Consumer Control: is a virtual subdevice
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input13/event14"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Consumer Control" (type: KEYBOARD, id 16)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:20:54 nixos X[864]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:20:54 nixos X[864]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:20:54 nixos X[864]: (**) Option "Device" "/dev/input/event22"
mai 17 23:20:54 nixos X[864]: (**) Option "_source" "_driver/libinput"
mai 17 23:20:54 nixos X[864]: (II) libinput: Microsoft Comfort Curve Keyboard 3000: is a virtual subdevice
mai 17 23:20:54 nixos X[864]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.1/0003:045E:0780.0005/input/input22/event22"
mai 17 23:20:54 nixos X[864]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: KEYBOARD, id 17)
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_model" "pc104"
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_layout" "us"
mai 17 23:20:54 nixos X[864]: (WW) Option "xkb_variant" requires a string value
mai 17 23:20:54 nixos X[864]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:20:54 nixos sddm[853]: Could not setup default cursor
mai 17 23:20:54 nixos sddm[853]: Running display setup script  "/nix/store/n4jh2yih22j421nq230v2b7ya9jqvrg7-Xsetup"
mai 17 23:20:54 nixos sddm[853]: Display server started.
mai 17 23:20:54 nixos sddm[853]: Socket server starting...
mai 17 23:20:54 nixos sddm[853]: Socket server started.
mai 17 23:20:54 nixos sddm[853]: Loading theme configuration from ""
mai 17 23:20:54 nixos sddm[853]: Greeter starting...
mai 17 23:20:54 nixos sddm[853]: Adding cookie to "/var/run/sddm/{4385ef0f-5934-43b9-9135-9438275b1f4a}"
mai 17 23:20:54 nixos sddm-helper[1042]: [PAM] Starting...
mai 17 23:20:54 nixos sddm-helper[1042]: [PAM] Authenticating...
mai 17 23:20:54 nixos sddm-helper[1042]: [PAM] returning.
mai 17 23:20:54 nixos sddm[853]: Greeter session started successfully
mai 17 23:20:54 nixos sddm[853]: Message received from greeter: Connect
mai 17 23:21:37 nixos sddm[853]: Message received from greeter: Login
mai 17 23:21:37 nixos sddm[853]: Reading from "/nix/store/n6y7labxmm5grzg33k84dmhxwm913nzi-desktops/share/wayland-sessions/gnome.desktop"
mai 17 23:21:37 nixos sddm[853]: Reading from "/nix/store/n6y7labxmm5grzg33k84dmhxwm913nzi-desktops/share/wayland-sessions/gnome.desktop"
mai 17 23:21:37 nixos sddm[853]: Session "/nix/store/n6y7labxmm5grzg33k84dmhxwm913nzi-desktops/share/wayland-sessions/gnome.desktop" selected, command: "/nix/store/c606n4ckgyw8wiwh4v1szz57rkhbpd31-gnome-session-3.32.0/bin/gnome-session"
mai 17 23:21:37 nixos sddm-helper[1084]: [PAM] Starting...
mai 17 23:21:37 nixos sddm-helper[1084]: [PAM] Authenticating...
mai 17 23:21:37 nixos sddm-helper[1084]: [PAM] Preparing to converse...
mai 17 23:21:37 nixos sddm-helper[1084]: [PAM] Conversation with 1 messages
mai 17 23:21:37 nixos sddm-helper[1084]: [PAM] returning.
mai 17 23:21:37 nixos sddm[853]: Authenticated successfully
mai 17 23:21:37 nixos sddm[853]: Jumping to VT 2
mai 17 23:21:37 nixos sddm[853]: VT mode didn't need to be fixed
mai 17 23:21:37 nixos X[864]: (II) event1  - Power Button: device removed
mai 17 23:21:37 nixos X[864]: (II) event0  - Power Button: device removed
mai 17 23:21:37 nixos X[864]: (II) event11 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:37 nixos X[864]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device removed
mai 17 23:21:37 nixos X[864]: (II) event16 - Razer Razer DeathAdder Elite System Control: device removed
mai 17 23:21:37 nixos X[864]: (II) event20 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:37 nixos X[864]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:21:37 nixos X[864]: (II) event10 - Eee PC WMI hotkeys: device removed
mai 17 23:21:37 nixos X[864]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device removed
mai 17 23:21:37 nixos X[864]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:21:38 nixos sddm-helper[1084]: pam_unix(sddm:session): session opened for user bbigras by (uid=0)
mai 17 23:21:38 nixos sddm[853]: Auth: sddm-helper exited successfully
mai 17 23:21:38 nixos sddm[853]: Greeter stopped.
mai 17 23:21:38 nixos sddm-helper[1084]: Starting: "/nix/store/fsjkd3jhc9b0v53py9dzq2i52a2fiqlb-sddm-0.18.1/share/sddm/scripts/wayland-session /nix/store/c606n4ckgyw8wiwh4v1szz57rkhbpd31-gnome-session-3.32.0/bin/gnome-session"
mai 17 23:21:38 nixos sddm[853]: Session started
mai 17 23:21:38 nixos sddm-helper[1084]: [PAM] Closing session
mai 17 23:21:38 nixos sddm-helper[1084]: pam_unix(sddm:session): session closed for user bbigras
mai 17 23:21:38 nixos sddm-helper[1084]: [PAM] Ended.
mai 17 23:21:38 nixos sddm[853]: Auth: sddm-helper exited successfully
mai 17 23:21:38 nixos X[864]: (II) UnloadModule: "libinput"
mai 17 23:21:38 nixos sddm[853]: Socket server stopping...
mai 17 23:21:38 nixos X[864]: (II) UnloadModule: "libinput"
mai 17 23:21:38 nixos sddm[853]: Socket server stopped.
mai 17 23:21:38 nixos sddm[853]: Display server stopping...
mai 17 23:21:38 nixos X[864]: (II) NVIDIA(GPU-0): Deleting GPU-0
mai 17 23:21:38 nixos X[864]: (II) Server terminated successfully (0). Closing log file.
mai 17 23:21:38 nixos sddm[853]: Display server stopped.
mai 17 23:21:38 nixos sddm[853]: Running display stop script  "/nix/store/w5j8pmwmyvfshyb5sfcjvmbklr3b8dw3-Xstop"
mai 17 23:21:38 nixos sddm[853]: Removing display ":0" ...
mai 17 23:21:38 nixos sddm[853]: Adding new display on vt 7 ...
mai 17 23:21:38 nixos sddm[853]: Loading theme configuration from ""
mai 17 23:21:38 nixos sddm[853]: Display server starting...
mai 17 23:21:38 nixos sddm[853]: Running: /nix/store/ll491467j2727nxppwbp39bbw97dj4fz-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{22947f6b-e442-40e7-9d9b-c4479cb060ec} -background none -noreset -displayfd 19 -seat seat0 vt7
mai 17 23:21:38 nixos X[1195]: X.Org X Server 1.20.4
mai 17 23:21:38 nixos X[1195]: X Protocol Version 11, Revision 0
mai 17 23:21:38 nixos X[1195]: Build Operating System: Linux 4.9.75-rc1 x86_64
mai 17 23:21:38 nixos X[1195]: Current Operating System: Linux nixos 4.19.37 #1-NixOS SMP Sat Apr 27 07:36:41 UTC 2019 x86_64
mai 17 23:21:38 nixos X[1195]: Kernel command line: initrd=\efi\nixos\1fzxg0j9nqm6xbdxb94nq9aw546dsc90-initrd-linux-4.19.37-initrd.efi systemConfig=/nix/store/qs7mqmbh888d5z1gn1qcmrm65k9fhvkl-nixos-system-nixos-19.09.git.35f1250 init=/nix/store/qs7mqmbh888d5z1gn1qcmrm65k9fhvkl-nixos-system-nixos-19.09.git.35f1250/init loglevel=4
mai 17 23:21:38 nixos X[1195]: Build Date: 26 February 2019  07:29:26PM
mai 17 23:21:38 nixos X[1195]:  
mai 17 23:21:38 nixos X[1195]: Current version of pixman: 0.38.0
mai 17 23:21:38 nixos X[1195]:         Before reporting problems, check http://wiki.x.org
mai 17 23:21:38 nixos X[1195]:         to make sure that you have the latest version.
mai 17 23:21:38 nixos X[1195]: Markers: (--) probed, (**) from config file, (==) default setting,
mai 17 23:21:38 nixos X[1195]:         (++) from command line, (!!) notice, (II) informational,
mai 17 23:21:38 nixos X[1195]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
mai 17 23:21:38 nixos X[1195]: (++) Log file: "/dev/null", Time: Fri May 17 23:21:38 2019
mai 17 23:21:38 nixos X[1195]: (++) Using config file: "/nix/store/k0w19gzrcchg4nbm0irmfdxlrzs1lhwd-xserver.conf"
mai 17 23:21:38 nixos X[1195]: (==) Using config directory: "/etc/X11/xorg.conf.d"
mai 17 23:21:38 nixos X[1195]: (==) Using system config directory "/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/share/X11/xorg.conf.d"
mai 17 23:21:38 nixos X[1195]: (==) ServerLayout "Layout[all]"
mai 17 23:21:38 nixos X[1195]: (**) |-->Screen "Screen-nvidia[0]" (0)
mai 17 23:21:38 nixos X[1195]: (**) |   |-->Monitor "<default monitor>"
mai 17 23:21:38 nixos X[1195]: (**) |   |-->Device "Device-nvidia[0]"
mai 17 23:21:38 nixos X[1195]: (==) No monitor specified for screen "Screen-nvidia[0]".
mai 17 23:21:38 nixos X[1195]:         Using a default monitor configuration.
mai 17 23:21:38 nixos X[1195]: (**) Option "DontZap" "on"
mai 17 23:21:38 nixos X[1195]: (**) Option "AllowMouseOpenFail" "on"
mai 17 23:21:38 nixos X[1195]: (==) Automatically adding devices
mai 17 23:21:38 nixos X[1195]: (==) Automatically enabling devices
mai 17 23:21:38 nixos X[1195]: (==) Automatically adding GPU devices
mai 17 23:21:38 nixos X[1195]: (==) Max clients allowed: 256, resource mask: 0x1fffff
mai 17 23:21:38 nixos X[1195]: (**) FontPath set to:
mai 17 23:21:38 nixos X[1195]:         /nix/store/yxhhidjwnrgn05pbki2xxv68lw9mzvdw-terminus-font-4.47/share/fonts/terminus,
mai 17 23:21:38 nixos X[1195]:         /nix/store/qvqx561q2dch6z815sdxwzxqxr29p6vq-proggyfonts-0.1/share/fonts/misc,
mai 17 23:21:38 nixos X[1195]:         /nix/store/qvqx561q2dch6z815sdxwzxqxr29p6vq-proggyfonts-0.1/share/fonts/truetype,
mai 17 23:21:38 nixos X[1195]:         /nix/store/h7kmd1pzn9c5k2xdw264sqiqskkijyz5-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:21:38 nixos X[1195]:         /nix/store/k85zhsv5ibcqxcx8a2jjwrpxlfab3kx0-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
mai 17 23:21:38 nixos X[1195]:         /nix/store/vxk7zjrhblwvpfqw4v8z0bl44k4barhw-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:21:38 nixos X[1195]:         /nix/store/x56bg5lcx1k6ff4qirvb9p8zhmijj61x-font-misc-misc-1.1.2/lib/X11/fonts/misc,
mai 17 23:21:38 nixos X[1195]:         /nix/store/vjyalw5m9i72qxx1mj5rznnlnf98sw59-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
mai 17 23:21:38 nixos X[1195]:         /nix/store/bsmby1zz15h41s4iiabb2hgzb8ph8asl-unifont-12.0.01/share/fonts,
mai 17 23:21:38 nixos X[1195]:         /nix/store/ay4fyl10rhr1alg41dvn0bps2wjdfrw4-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
mai 17 23:21:38 nixos X[1195]:         /nix/store/wid5z6zi05xcsl0hr7nbl7mgxylpv1ni-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
mai 17 23:21:38 nixos X[1195]: (**) ModulePath set to "/nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/extensions,/nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/drivers,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/extensions,/nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/drivers,/nix/store/q3bjdgpyv1cvwxgrzarv04ragiv3c6rg-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/pa62hcac22ni8q49s8prxm5mcggvbliq-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
mai 17 23:21:38 nixos X[1195]: (II) The server relies on udev to provide the list of input devices.
mai 17 23:21:38 nixos X[1195]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
mai 17 23:21:38 nixos X[1195]: (II) Loader magic: 0x623d40
mai 17 23:21:38 nixos X[1195]: (II) Module ABI versions:
mai 17 23:21:38 nixos X[1195]:         X.Org ANSI C Emulation: 0.4
mai 17 23:21:38 nixos X[1195]:         X.Org Video Driver: 24.0
mai 17 23:21:38 nixos X[1195]:         X.Org XInput driver : 24.1
mai 17 23:21:38 nixos X[1195]:         X.Org Server Extension : 10.0
mai 17 23:21:38 nixos X[1195]: (++) using VT number 7
mai 17 23:21:38 nixos X[1195]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
mai 17 23:21:38 nixos X[1195]: (II) xfree86: Adding drm device (/dev/dri/card0)
mai 17 23:21:38 nixos X[1195]: (--) PCI:*(1@0:0:0) 10de:1183:10de:1000 rev 161, Mem @ 0xf6000000/16777216, 0xe8000000/134217728, 0xf0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/131072
mai 17 23:21:38 nixos X[1195]: (II) Open ACPI successful (/var/run/acpid.socket)
mai 17 23:21:38 nixos X[1195]: (II) "glx" will be loaded by default.
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "glx"
mai 17 23:21:38 nixos X[1195]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/extensions/libglx.so
mai 17 23:21:38 nixos X[1195]: (II) Module glx: vendor="X.Org Foundation"
mai 17 23:21:38 nixos X[1195]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:21:38 nixos X[1195]:         ABI class: X.Org Server Extension, version 10.0
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "nvidia"
mai 17 23:21:38 nixos X[1195]: (II) Loading /nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/drivers/nvidia_drv.so
mai 17 23:21:38 nixos X[1195]: (II) Module nvidia: vendor="NVIDIA Corporation"
mai 17 23:21:38 nixos X[1195]:         compiled for 4.0.2, module version = 1.0.0
mai 17 23:21:38 nixos X[1195]:         Module class: X.Org Video Driver
mai 17 23:21:38 nixos X[1195]: (II) NVIDIA dlloader X Driver  418.56  Fri Mar 15 12:37:35 CDT 2019
mai 17 23:21:38 nixos X[1195]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
mai 17 23:21:38 nixos X[1195]: (II) Loading sub module "fb"
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "fb"
mai 17 23:21:38 nixos X[1195]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/libfb.so
mai 17 23:21:38 nixos X[1195]: (II) Module fb: vendor="X.Org Foundation"
mai 17 23:21:38 nixos X[1195]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:21:38 nixos X[1195]:         ABI class: X.Org ANSI C Emulation, version 0.4
mai 17 23:21:38 nixos X[1195]: (II) Loading sub module "wfb"
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "wfb"
mai 17 23:21:38 nixos X[1195]: (II) Loading /nix/store/zazv92mqbs7860n614vbmpzdzyrd6fan-xorg-server-1.20.4/lib/xorg/modules/libwfb.so
mai 17 23:21:38 nixos X[1195]: (II) Module wfb: vendor="X.Org Foundation"
mai 17 23:21:38 nixos X[1195]:         compiled for 1.20.4, module version = 1.0.0
mai 17 23:21:38 nixos X[1195]:         ABI class: X.Org ANSI C Emulation, version 0.4
mai 17 23:21:38 nixos X[1195]: (II) Loading sub module "ramdac"
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "ramdac"
mai 17 23:21:38 nixos X[1195]: (II) Module "ramdac" already built-in
mai 17 23:21:38 nixos X[1195]: (II) NVIDIA(0): Creating default Display subsection in Screen section
mai 17 23:21:38 nixos X[1195]:         "Screen-nvidia[0]" for depth/fbbpp 24/32
mai 17 23:21:38 nixos X[1195]: (==) NVIDIA(0): Depth 24, (==) framebuffer bpp 32
mai 17 23:21:38 nixos X[1195]: (==) NVIDIA(0): RGB weight 888
mai 17 23:21:38 nixos X[1195]: (==) NVIDIA(0): Default visual is TrueColor
mai 17 23:21:38 nixos X[1195]: (==) NVIDIA(0): Using gamma correction (1.0, 1.0, 1.0)
mai 17 23:21:38 nixos X[1195]: (**) NVIDIA(0): Enabling 2D acceleration
mai 17 23:21:38 nixos X[1195]: (II) Loading sub module "glxserver_nvidia"
mai 17 23:21:38 nixos X[1195]: (II) LoadModule: "glxserver_nvidia"
mai 17 23:21:38 nixos X[1195]: (II) Loading /nix/store/nfw75q41zygiacllsmxbd65r010hlxml-nvidia-x11-418.56-4.19.37-bin/lib/xorg/modules/extensions/libglxserver_nvidia.so
mai 17 23:21:38 nixos X[1195]: (II) Module glxserver_nvidia: vendor="NVIDIA Corporation"
mai 17 23:21:38 nixos X[1195]:         compiled for 4.0.2, module version = 1.0.0
mai 17 23:21:38 nixos X[1195]:         Module class: X.Org Server Extension
mai 17 23:21:38 nixos X[1195]: (II) NVIDIA GLX Module  418.56  Fri Mar 15 12:36:35 CDT 2019
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0): Valid display device(s) on GPU-0 at PCI:1:0:0
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     CRT-0
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     DFP-0 (boot)
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     DFP-1
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     DFP-2
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     DFP-3
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     DFP-4
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): NVIDIA GPU GeForce GTX 660 Ti (GK104) at PCI:1:0:0 (GPU-0)
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0): Memory: 2097152 kBytes
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0): VideoBIOS: 80.04.4b.00.0f
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): Detected PCI Express Link width: 16X
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): CRT-0: disconnected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): connected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): Internal TMDS
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): Ancor Communications Inc VS248 (DFP-0): 330.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-1: disconnected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-1: Internal TMDS
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-1: 165.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-2: disconnected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-2: Internal TMDS
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-2: 165.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-3: disconnected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-3: Internal TMDS
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-3: 330.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-4: disconnected
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-4: Internal DisplayPort
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0): DFP-4: 960.0 MHz maximum pixel clock
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(GPU-0):
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0):
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0): No modes were requested; the default mode "nvidia-auto-select"
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0):     will be used as the requested mode.
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0):
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): Validated MetaModes:
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0):     "DFP-0:nvidia-auto-select"
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): Virtual screen size determined to be 1920 x 1080
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0): DPI set to (92, 91); computed from "UseEdidDpi" X config
mai 17 23:21:39 nixos X[1195]: (--) NVIDIA(0):     option
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA: Using 6144.00 MB of virtual memory for indirect memory
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA:     access.
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): Setting mode "DFP-0:nvidia-auto-select"
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0): Disabling shared memory pixmaps
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0): Backing store enabled
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0): Silken mouse enabled
mai 17 23:21:39 nixos X[1195]: (==) NVIDIA(0): DPMS enabled
mai 17 23:21:39 nixos X[1195]: (WW) NVIDIA(0): Option "RandRRotation" is not used
mai 17 23:21:39 nixos X[1195]: (II) Loading sub module "dri2"
mai 17 23:21:39 nixos X[1195]: (II) LoadModule: "dri2"
mai 17 23:21:39 nixos X[1195]: (II) Module "dri2" already built-in
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): [DRI2] Setup complete
mai 17 23:21:39 nixos X[1195]: (II) NVIDIA(0): [DRI2]   VDPAU driver: nvidia
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension Generic Event Extension
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension SHAPE
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension MIT-SHM
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XInputExtension
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XTEST
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension BIG-REQUESTS
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension SYNC
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XKEYBOARD
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XC-MISC
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension SECURITY
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XFIXES
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension RENDER
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension RANDR
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension COMPOSITE
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension DAMAGE
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension MIT-SCREEN-SAVER
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension DOUBLE-BUFFER
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension RECORD
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension DPMS
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension Present
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension DRI3
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension X-Resource
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XVideo
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XVideo-MotionCompensation
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension GLX
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension GLX
mai 17 23:21:39 nixos X[1195]: (II) Indirect GLX disabled.
mai 17 23:21:39 nixos X[1195]: (II) GLX: Another vendor is already registered for screen 0
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XFree86-VidModeExtension
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XFree86-DGA
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XFree86-DRI
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension DRI2
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension NV-GLX
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension NV-CONTROL
mai 17 23:21:39 nixos X[1195]: (II) Initializing extension XINERAMA
mai 17 23:21:39 nixos X[1195]: The XKEYBOARD keymap compiler (xkbcomp) reports:
mai 17 23:21:39 nixos X[1195]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
mai 17 23:21:39 nixos X[1195]: >                   X11 cannot support keycodes above 255.
mai 17 23:21:39 nixos X[1195]: >                   This warning only shows for the first high keycode.
mai 17 23:21:39 nixos X[1195]: Errors from xkbcomp are not fatal to the X server
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Power Button (/dev/input/event1)
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) LoadModule: "libinput"
mai 17 23:21:39 nixos X[1195]: (II) Loading /nix/store/pa62hcac22ni8q49s8prxm5mcggvbliq-xf86-input-libinput-0.28.2/lib/xorg/modules/input/libinput_drv.so
mai 17 23:21:39 nixos X[1195]: (II) Module libinput: vendor="X.Org Foundation"
mai 17 23:21:39 nixos X[1195]:         compiled for 1.20.4, module version = 0.28.2
mai 17 23:21:39 nixos X[1195]:         Module class: X.Org XInput Driver
mai 17 23:21:39 nixos X[1195]:         ABI class: X.Org XInput driver, version 24.1
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Power Button'
mai 17 23:21:39 nixos X[1195]: (**) Power Button: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event1"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event1  - Power Button: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event1  - Power Button: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event1  - Power Button: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input1/event1"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: The XKEYBOARD keymap compiler (xkbcomp) reports:
mai 17 23:21:39 nixos X[1195]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
mai 17 23:21:39 nixos X[1195]: >                   X11 cannot support keycodes above 255.
mai 17 23:21:39 nixos X[1195]: >                   This warning only shows for the first high keycode.
mai 17 23:21:39 nixos X[1195]: Errors from xkbcomp are not fatal to the X server
mai 17 23:21:39 nixos X[1195]: (II) event1  - Power Button: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event1  - Power Button: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Power Button (/dev/input/event0)
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Power Button: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Power Button'
mai 17 23:21:39 nixos X[1195]: (**) Power Button: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event0"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event0  - Power Button: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event0  - Power Button: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event0  - Power Button: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input0/event0"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 7)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event0  - Power Button: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event0  - Power Button: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=3 (/dev/input/event13)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=7 (/dev/input/event15)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=8 (/dev/input/event17)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA NVidia HDMI/DP,pcm=9 (/dev/input/event19)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Front Mic (/dev/input/event2)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Rear Mic (/dev/input/event3)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Line (/dev/input/event4)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Line Out Front (/dev/input/event5)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Line Out Surround (/dev/input/event6)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Line Out CLFE (/dev/input/event7)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Line Out Side (/dev/input/event8)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device HDA Intel PCH Front Headphone (/dev/input/event9)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event11)
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: Applying InputClass "evdev pointer catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: Applying InputClass "libinput pointer catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event11"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: is tagged by udev as: Mouse
mai 17 23:21:39 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: device is a pointer
mai 17 23:21:39 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.0/0003:1532:005C.0001/input/input11/event11"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite" (type: MOUSE, id 8)
mai 17 23:21:39 nixos X[1195]: (**) Option "AccelerationScheme" "none"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: (accel) selected scheme none/0
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: (accel) acceleration factor: 2.000
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: (accel) acceleration threshold: 4
mai 17 23:21:39 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: is tagged by udev as: Mouse
mai 17 23:21:39 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: device is a pointer
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/mouse0)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite Keyboard (/dev/input/event12)
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Keyboard: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Keyboard'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Keyboard: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event12"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input12/event12"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Keyboard" (type: KEYBOARD, id 9)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite Consumer Control (/dev/input/event14)
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Consumer Control'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event14"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device removed
mai 17 23:21:39 nixos X[1195]: (II) libinput: Razer Razer DeathAdder Elite Consumer Control: needs a virtual subdevice
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input13/event14"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Consumer Control" (type: MOUSE, id 10)
mai 17 23:21:39 nixos X[1195]: (**) Option "AccelerationScheme" "none"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) selected scheme none/0
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) acceleration factor: 2.000
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: (accel) acceleration threshold: 4
mai 17 23:21:39 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite System Control (/dev/input/event16)
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite System Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite System Control'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite System Control: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event16"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input14/event16"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite System Control" (type: KEYBOARD, id 11)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event18)
mai 17 23:21:39 nixos X[1195]: (II) No input driver specified, ignoring this device.
mai 17 23:21:39 nixos X[1195]: (II) This device may have been added with another device file.
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Razer Razer DeathAdder Elite (/dev/input/event20)
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event20"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.2/0003:1532:005C.0003/input/input20/event20"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite" (type: KEYBOARD, id 12)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Microsoft Comfort Curve Keyboard 3000 (/dev/input/event21)
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event21"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.0/0003:045E:0780.0004/input/input21/event21"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: KEYBOARD, id 13)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Microsoft Comfort Curve Keyboard 3000 (/dev/input/event22)
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event22"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:21:39 nixos X[1195]: (II) libinput: Microsoft Comfort Curve Keyboard 3000: needs a virtual subdevice
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.1/0003:045E:0780.0005/input/input22/event22"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: MOUSE, id 14)
mai 17 23:21:39 nixos X[1195]: (**) Option "AccelerationScheme" "none"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) selected scheme none/0
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) acceleration factor: 2.000
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: (accel) acceleration threshold: 4
mai 17 23:21:39 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) config/udev: Adding input device Eee PC WMI hotkeys (/dev/input/event10)
mai 17 23:21:39 nixos X[1195]: (**) Eee PC WMI hotkeys: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Eee PC WMI hotkeys: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Eee PC WMI hotkeys: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Eee PC WMI hotkeys'
mai 17 23:21:39 nixos X[1195]: (**) Eee PC WMI hotkeys: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event10"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "server/udev"
mai 17 23:21:39 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: device removed
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/platform/eeepc-wmi/input/input10/event10"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Eee PC WMI hotkeys" (type: KEYBOARD, id 15)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: is tagged by udev as: Keyboard
mai 17 23:21:39 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: device is a keyboard
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Razer Razer DeathAdder Elite Consumer Control'
mai 17 23:21:39 nixos X[1195]: (**) Razer Razer DeathAdder Elite Consumer Control: always reports core events
mai 17 23:21:39 nixos sddm[853]: Setting default cursor
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event14"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "_driver/libinput"
mai 17 23:21:39 nixos X[1195]: (II) libinput: Razer Razer DeathAdder Elite Consumer Control: is a virtual subdevice
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.5/3-1.5:1.1/0003:1532:005C.0002/input/input13/event14"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Razer Razer DeathAdder Elite Consumer Control" (type: KEYBOARD, id 16)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "Keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "evdev keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: Applying InputClass "libinput keyboard catchall"
mai 17 23:21:39 nixos X[1195]: (II) Using input driver 'libinput' for 'Microsoft Comfort Curve Keyboard 3000'
mai 17 23:21:39 nixos X[1195]: (**) Microsoft Comfort Curve Keyboard 3000: always reports core events
mai 17 23:21:39 nixos X[1195]: (**) Option "Device" "/dev/input/event22"
mai 17 23:21:39 nixos X[1195]: (**) Option "_source" "_driver/libinput"
mai 17 23:21:39 nixos X[1195]: (II) libinput: Microsoft Comfort Curve Keyboard 3000: is a virtual subdevice
mai 17 23:21:39 nixos X[1195]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:1d.0/usb3/3-1/3-1.6/3-1.6:1.1/0003:045E:0780.0005/input/input22/event22"
mai 17 23:21:39 nixos X[1195]: (II) XINPUT: Adding extended input device "Microsoft Comfort Curve Keyboard 3000" (type: KEYBOARD, id 17)
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_model" "pc104"
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_layout" "us"
mai 17 23:21:39 nixos X[1195]: (WW) Option "xkb_variant" requires a string value
mai 17 23:21:39 nixos X[1195]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
mai 17 23:21:39 nixos sddm[853]: Could not setup default cursor
mai 17 23:21:39 nixos sddm[853]: Running display setup script  "/nix/store/n4jh2yih22j421nq230v2b7ya9jqvrg7-Xsetup"
mai 17 23:21:39 nixos sddm[853]: Display server started.
mai 17 23:21:39 nixos sddm[853]: Socket server starting...
mai 17 23:21:39 nixos sddm[853]: Socket server started.
mai 17 23:21:39 nixos sddm[853]: Loading theme configuration from ""
mai 17 23:21:39 nixos sddm[853]: Greeter starting...
mai 17 23:21:39 nixos sddm[853]: Adding cookie to "/var/run/sddm/{22947f6b-e442-40e7-9d9b-c4479cb060ec}"
mai 17 23:21:39 nixos sddm-helper[1205]: [PAM] Starting...
mai 17 23:21:39 nixos sddm-helper[1205]: [PAM] Authenticating...
mai 17 23:21:39 nixos sddm-helper[1205]: [PAM] returning.
mai 17 23:21:39 nixos sddm[853]: Greeter session started successfully
mai 17 23:21:39 nixos sddm[853]: Message received from greeter: Connect
mai 17 23:21:42 nixos X[1195]: (II) event1  - Power Button: device removed
mai 17 23:21:42 nixos X[1195]: (II) event0  - Power Button: device removed
mai 17 23:21:42 nixos X[1195]: (II) event11 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:42 nixos X[1195]: (II) event12 - Razer Razer DeathAdder Elite Keyboard: device removed
mai 17 23:21:42 nixos X[1195]: (II) event16 - Razer Razer DeathAdder Elite System Control: device removed
mai 17 23:21:42 nixos X[1195]: (II) event20 - Razer Razer DeathAdder Elite: device removed
mai 17 23:21:42 nixos X[1195]: (II) event21 - Microsoft Comfort Curve Keyboard 3000: device removed
mai 17 23:21:42 nixos X[1195]: (II) event10 - Eee PC WMI hotkeys: device removed
mai 17 23:21:42 nixos X[1195]: (II) event14 - Razer Razer DeathAdder Elite Consumer Control: device removed
mai 17 23:21:42 nixos X[1195]: (II) event22 - Microsoft Comfort Curve Keyboard 3000: device removed
```
