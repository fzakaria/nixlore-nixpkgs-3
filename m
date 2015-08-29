From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 15:29:21 +0000
Message-ID: <9522.c135999558@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-135999558
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The content of the file is included below, but I don't think it will help, I have the same issue using build-vm on default kernel (this log is for 4.1.6) and without the nvidia card.
```
[    29.065] 
X.Org X Server 1.17.2
Release Date: 2015-06-16
[    29.065] X Protocol Version 11, Revision 0
[    29.065] Build Operating System: Linux 3.14.36 x86_64 
[    29.065] Current Operating System: Linux tardesk 4.1.6 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64
[    29.065] Kernel command line: initrd=\efi\nixos\4fh1xnad1na1hj3x8fxgrcqbhl8hvc7f-initrd-initrd.efi systemConfig=/nix/store/sw95n216gxc0nvhxgc9b22dcgsd9n4ly-nixos-15.09.20.ca93c25 init=/nix/store/sw95n216gxc0nvhxgc9b22dcgsd9n4ly-nixos-15.09.20.ca93c25/init loglevel=4
[    29.065] Build Date: 27 August 2015  09:26:01PM
[    29.065]  
[    29.065] Current version of pixman: 0.32.6
[    29.065]    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
[    29.065] Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[    29.065] (++) Log file: "/var/log/X.0.log", Time: Sat Aug 29 17:53:05 2015
[    29.109] (++) Using config file: "/nix/store/1ni42807bwfm1mlmygv5j92w53mdb16s-xserver.conf"
[    29.109] (==) Using system config directory "/nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/share/X11/xorg.conf.d"
[    29.305] (==) ServerLayout "Layout[all]"
[    29.305] (**) |-->Screen "Screen-nvidia[0]" (0)
[    29.305] (**) |   |-->Monitor "<default monitor>"
[    29.312] (**) |   |-->Device "Device-nvidia[0]"
[    29.312] (==) No monitor specified for screen "Screen-nvidia[0]".
    Using a default monitor configuration.
[    29.312] (**) Option "AllowMouseOpenFail" "on"
[    29.312] (==) Automatically adding devices
[    29.312] (==) Automatically enabling devices
[    29.312] (==) Automatically adding GPU devices
[    29.770] (**) FontPath set to:
    /nix/store/7sny3vpvpdnq0f0f2cpdqh72k7fm7awc-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
    /nix/store/13bcm7ng287g6bql10vy9ifpkd0g4vzs-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/pfylzz8nnsr3vn28c1p6v0ji14pw27d1-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
    /nix/store/vvvcpwglnx7zydsjg4y6xwm1b9c6kvfq-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/pdv4m3g23k4yp0g950sl5zm5q2lp7sxn-font-misc-misc-1.1.2/lib/X11/fonts/misc,
    /nix/store/lcsxjs0zp8k1v5cmsmhbdzvw4bcsy6vl-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
    /nix/store/viyy37zgz1fs456ba2y4013h818h6jrx-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/jlmfgcwp35y3qdlh670lzqw9sklr8g4j-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[    29.770] (**) ModulePath set to "/nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib,/nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/xorg/modules,/nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/xorg/modules/extensions,/nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/xorg/modules/drivers,/nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/tls,/nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/lib/xorg/modules,/nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/lib/xorg/modules/extensions,/nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/lib/xorg/modules/drivers,/nix/store/dwv2mq5r1cq8jqgdl45frnx3dsm0bwnw-xf86-input-evdev-2.9.2/lib/xorg/modules/input"
[    29.770] (II) The server relies on udev to provide the list of input devices.
    If no devices become available, reconfigure udev or disable AutoAddDevices.
[    29.770] (II) Loader magic: 0x80df40
[    29.770] (II) Module ABI versions:
[    29.770]    X.Org ANSI C Emulation: 0.4
[    29.770]    X.Org Video Driver: 19.0
[    29.770]    X.Org XInput driver : 21.0
[    29.770]    X.Org Server Extension : 9.0
[    29.770] (EE) systemd-logind: failed to get session: PID 738 does not belong to any known session
[    29.770] (II) xfree86: Adding drm device (/dev/dri/card0)
[    29.771] (--) PCI:*(0:1:0:0) 10de:1380:1462:3102 rev 162, Mem @ 0xf6000000/16777216, 0xe0000000/268435456, 0xf0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
[    29.771] (II) Open ACPI successful (/var/run/acpid.socket)
[    29.771] (II) "glx" will be loaded by default.
[    29.771] (II) LoadModule: "glx"
[    29.807] (II) Loading /nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/xorg/modules/extensions/libglx.so
[    31.182] (II) Module glx: vendor="NVIDIA Corporation"
[    31.182]    compiled for 4.0.2, module version = 1.0.0
[    31.182]    Module class: X.Org Server Extension
[    31.189] (II) NVIDIA GLX Module  352.30  Tue Jul 21 18:22:32 PDT 2015
[    31.195] (II) LoadModule: "nvidia"
[    31.204] (II) Loading /nix/store/28y50rgycac02laaj08gqvyylfjj134x-nvidia-x11-352.30-4.1.6/lib/xorg/modules/drivers/nvidia_drv.so
[    31.247] (II) Module nvidia: vendor="NVIDIA Corporation"
[    31.247]    compiled for 4.0.2, module version = 1.0.0
[    31.247]    Module class: X.Org Video Driver
[    31.256] (II) NVIDIA dlloader X Driver  352.30  Tue Jul 21 18:01:20 PDT 2015
[    31.256] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[    31.256] (++) using VT number 7

[    31.258] (II) Loading sub module "fb"
[    31.258] (II) LoadModule: "fb"
[    31.277] (II) Loading /nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/lib/xorg/modules/libfb.so
[    31.289] (II) Module fb: vendor="X.Org Foundation"
[    31.289]    compiled for 1.17.2, module version = 1.0.0
[    31.289]    ABI class: X.Org ANSI C Emulation, version 0.4
[    31.289] (II) Loading sub module "wfb"
[    31.289] (II) LoadModule: "wfb"
[    31.326] (II) Loading /nix/store/hhim7532axsi5y12k6wisgpi4axykfms-xorg-server-1.17.2/lib/xorg/modules/libwfb.so
[    31.326] (II) Module wfb: vendor="X.Org Foundation"
[    31.326]    compiled for 1.17.2, module version = 1.0.0
[    31.326]    ABI class: X.Org ANSI C Emulation, version 0.4
[    31.326] (II) Loading sub module "ramdac"
[    31.326] (II) LoadModule: "ramdac"
[    31.326] (II) Module "ramdac" already built-in
[    31.327] (II) NVIDIA(0): Creating default Display subsection in Screen section
    "Screen-nvidia[0]" for depth/fbbpp 24/32
[    31.327] (==) NVIDIA(0): Depth 24, (==) framebuffer bpp 32
[    31.327] (==) NVIDIA(0): RGB weight 888
[    31.327] (==) NVIDIA(0): Default visual is TrueColor
[    31.327] (==) NVIDIA(0): Using gamma correction (1.0, 1.0, 1.0)
[    31.328] (**) NVIDIA(0): Enabling 2D acceleration
[    31.963] (II) NVIDIA: Allocated GPU:0 (GPU-1467dc77-26c6-ce0e-1d56-2ea40bd47c36) @
[    31.963] (II) NVIDIA:     PCI:0000:01:00.0
[    32.000] (--) NVIDIA(0): Valid display device(s) on GPU-0 at PCI:1:0:0
[    32.000] (--) NVIDIA(0):     CRT-0
[    32.000] (--) NVIDIA(0):     DFP-0
[    32.000] (--) NVIDIA(0):     DFP-1 (boot)
[    32.001] (--) NVIDIA(0): CRT-0: disconnected
[    32.001] (--) NVIDIA(0): CRT-0: 400.0 MHz maximum pixel clock
[    32.001] (--) NVIDIA(0): 
[    32.001] (--) NVIDIA(0): DFP-0: disconnected
[    32.001] (--) NVIDIA(0): DFP-0: Internal TMDS
[    32.001] (--) NVIDIA(0): DFP-0: 330.0 MHz maximum pixel clock
[    32.001] (--) NVIDIA(0): 
[    32.011] (--) NVIDIA(0): DELL U2410 (DFP-1): connected
[    32.011] (--) NVIDIA(0): DELL U2410 (DFP-1): Internal TMDS
[    32.011] (--) NVIDIA(0): DELL U2410 (DFP-1): 165.0 MHz maximum pixel clock
[    32.011] (--) NVIDIA(0): 
[    32.011] (II) NVIDIA(GPU-0): Found DRM driver nvidia-drm (20150116)
[    32.011] (II) NVIDIA(0): NVIDIA GPU GeForce GTX 750 Ti (GM107-A) at PCI:1:0:0 (GPU-0)
[    32.011] (--) NVIDIA(0): Memory: 2097152 kBytes
[    32.011] (--) NVIDIA(0): VideoBIOS: 82.07.32.00.18
[    32.011] (II) NVIDIA(0): Detected PCI Express Link width: 16X
[    32.017] (**) NVIDIA(0): Using HorizSync/VertRefresh ranges from the EDID for display
[    32.018] (**) NVIDIA(0):     device DELL U2410 (DFP-1) (Using EDID frequencies has been
[    32.018] (**) NVIDIA(0):     enabled on all display devices.)
[    32.019] (==) NVIDIA(0): 
[    32.019] (==) NVIDIA(0): No modes were requested; the default mode "nvidia-auto-select"
[    32.019] (==) NVIDIA(0):     will be used as the requested mode.
[    32.019] (==) NVIDIA(0): 
[    32.019] (II) NVIDIA(0): Validated MetaModes:
[    32.019] (II) NVIDIA(0):     "DFP-1:nvidia-auto-select"
[    32.019] (II) NVIDIA(0): Virtual screen size determined to be 1920 x 1200
[    32.026] (--) NVIDIA(0): DPI set to (93, 95); computed from "UseEdidDpi" X config
[    32.026] (--) NVIDIA(0):     option
[    32.026] (--) Depth 24 pixmap format is 32 bpp
[    32.026] (II) NVIDIA: Using 3072.00 MB of virtual memory for indirect memory
[    32.026] (II) NVIDIA:     access.
[    32.048] (II) NVIDIA(0): Setting mode "DFP-1:nvidia-auto-select"
[    32.112] (==) NVIDIA(0): Disabling shared memory pixmaps
[    32.112] (==) NVIDIA(0): Backing store enabled
[    32.112] (==) NVIDIA(0): Silken mouse enabled
[    32.113] (==) NVIDIA(0): DPMS enabled
[    32.113] (WW) NVIDIA(0): Option "RandRRotation" is not used
[    32.113] (II) Loading sub module "dri2"
[    32.113] (II) LoadModule: "dri2"
[    32.113] (II) Module "dri2" already built-in
[    32.113] (II) NVIDIA(0): [DRI2] Setup complete
[    32.113] (II) NVIDIA(0): [DRI2]   VDPAU driver: nvidia
[    32.113] (--) RandR disabled
[    32.189] (II) Initializing extension GLX
[    32.189] (II) Indirect GLX disabled.(II) config/udev: Adding input device Power Button (/dev/input/event2)
[    32.762] (**) Power Button: Applying InputClass "evdev keyboard catchall"
[    32.762] (**) Power Button: Applying InputClass "Keyboard catchall"
[    32.762] (II) LoadModule: "evdev"
[    32.856] (II) Loading /nix/store/dwv2mq5r1cq8jqgdl45frnx3dsm0bwnw-xf86-input-evdev-2.9.2/lib/xorg/modules/input/evdev_drv.so
[    32.951] (II) Module evdev: vendor="X.Org Foundation"
[    32.951]    compiled for 1.17.2, module version = 2.9.2
[    32.951]    Module class: X.Org XInput Driver
[    32.951]    ABI class: X.Org XInput driver, version 21.0
[    32.951] (II) Using input driver 'evdev' for 'Power Button'
[    32.951] (**) Power Button: always reports core events
[    32.951] (**) evdev: Power Button: Device: "/dev/input/event2"
[    32.951] (--) evdev: Power Button: Vendor 0 Product 0x1
[    32.951] (--) evdev: Power Button: Found keys
[    32.951] (II) evdev: Power Button: Configuring as keyboard
[    32.951] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input4/event2"
[    32.951] (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
[    32.951] (**) Option "xkb_rules" "evdev"
[    32.951] (**) Option "xkb_model" "pc104"
[    32.951] (**) Option "xkb_layout" "us"
[    32.951] (WW) Option "xkb_variant" requires a string value
[    32.951] (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
[    32.977] (II) config/udev: Adding input device Power Button (/dev/input/event0)
[    32.977] (**) Power Button: Applying InputClass "evdev keyboard catchall"
[    32.977] (**) Power Button: Applying InputClass "Keyboard catchall"
[    32.977] (II) Using input driver 'evdev' for 'Power Button'
[    32.977] (**) Power Button: always reports core events
[    32.977] (**) evdev: Power Button: Device: "/dev/input/event0"
[    32.977] (--) evdev: Power Button: Vendor 0 Product 0x1
[    32.977] (--) evdev: Power Button: Found keys
[    32.977] (II) evdev: Power Button: Configuring as keyboard
[    32.977] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0C:00/input/input2/event0"
[    32.977] (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 7)
[    32.977] (**) Option "xkb_rules" "evdev"
[    32.977] (**) Option "xkb_model" "pc104"
[    32.977] (**) Option "xkb_layout" "us"
[    32.977] (WW) Option "xkb_variant" requires a string value
[    32.977] (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
[    32.977] (II) config/udev: Adding input device Sleep Button (/dev/input/event1)
[    32.977] (**) Sleep Button: Applying InputClass "evdev keyboard catchall"
[    32.977] (**) Sleep Button: Applying InputClass "Keyboard catchall"
[    32.977] (II) Using input driver 'evdev' for 'Sleep Button'
[    32.977] (**) Sleep Button: always reports core events
[    32.977] (**) evdev: Sleep Button: Device: "/dev/input/event1"
[    32.977] (--) evdev: Sleep Button: Vendor 0 Product 0x3
[    32.977] (--) evdev: Sleep Button: Found keys
[    32.977] (II) evdev: Sleep Button: Configuring as keyboard
[    32.977] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0E:00/input/input3/event1"
[    32.977] (II) XINPUT: Adding extended input device "Sleep Button" (type: KEYBOARD, id 8)
[    32.977] (**) Option "xkb_rules" "evdev"
[    32.977] (**) Option "xkb_model" "pc104"
[    32.977] (**) Option "xkb_layout" "us"
[    32.977] (WW) Option "xkb_variant" requires a string value
[    32.977] (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
[    32.978] (II) config/udev: Adding input device Microsoft Microsoft 3-Button Mouse with IntelliEye(TM) (/dev/input/event4)
[    32.978] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Applying InputClass "evdev pointer catchall"
[    32.978] (II) Using input driver 'evdev' for 'Microsoft Microsoft 3-Button Mouse with IntelliEye(TM)'
[    32.978] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): always reports core events
[    32.978] (**) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Device: "/dev/input/event4"
[    33.029] (--) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Vendor 0x45e Product 0x40
[    33.029] (--) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Found 3 mouse buttons
[    33.029] (--) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Found scroll wheel(s)
[    33.029] (--) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Found relative axes
[    33.029] (--) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Found x and y relative axes
[    33.029] (II) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Configuring as mouse
[    33.029] (II) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): Adding scrollwheel support
[    33.029] (**) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): YAxisMapping: buttons 4 and 5
[    33.029] (**) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): EmulateWheelButton: 4, EmulateWheelInertia: 10, EmulateWheelTimeout: 200
[    33.029] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb3/3-3/3-3.2/3-3.2:1.0/0003:045E:0040.0001/input/input7/event4"
[    33.029] (II) XINPUT: Adding extended input device "Microsoft Microsoft 3-Button Mouse with IntelliEye(TM)" (type: MOUSE, id 9)
[    33.029] (II) evdev: Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): initialized for relative axes.
[    33.029] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): (accel) keeping acceleration scheme 1
[    33.029] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): (accel) acceleration profile 0
[    33.029] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): (accel) acceleration factor: 2.000
[    33.029] (**) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): (accel) acceleration threshold: 4
[    33.029] (II) config/udev: Adding input device Microsoft Microsoft 3-Button Mouse with IntelliEye(TM) (/dev/input/mouse0)
[    33.029] (II) No input driver specified, ignoring this device.
[    33.029] (II) This device may have been added with another device file.
[    33.029] (II) config/udev: Adding input device LITEON Technology USB Keyboard (/dev/input/event5)
[    33.029] (**) LITEON Technology USB Keyboard: Applying InputClass "evdev keyboard catchall"
[    33.029] (**) LITEON Technology USB Keyboard: Applying InputClass "Keyboard catchall"
[    33.029] (II) Using input driver 'evdev' for 'LITEON Technology USB Keyboard'
[    33.029] (**) LITEON Technology USB Keyboard: always reports core events
[    33.029] (**) evdev: LITEON Technology USB Keyboard: Device: "/dev/input/event5"
[    33.029] (--) evdev: LITEON Technology USB Keyboard: Vendor 0x45e Product 0x78c
[    33.029] (--) evdev: LITEON Technology USB Keyboard: Found keys
[    33.029] (II) evdev: LITEON Technology USB Keyboard: Configuring as keyboard
[    33.029] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:14.0/usb3/3-3/3-3.3/3-3.3:1.0/0003:045E:078C.0002/input/input8/event5"
[    33.029] (II) XINPUT: Adding extended input device "LITEON Technology USB Keyboard" (type: KEYBOARD, id 10)
[    33.029] (**) Option "xkb_rules" "evdev"
[    33.029] (**) Option "xkb_model" "pc104"
[    33.029] (**) Option "xkb_layout" "us"
[    33.029] (WW) Option "xkb_variant" requires a string value
[    33.029] (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
[    33.029] (II) config/udev: Adding input device HDA Digital PCBeep (/dev/input/event3)
[    33.029] (II) No input driver specified, ignoring this device.
[    33.029] (II) This device may have been added with another device file.
[    34.675] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    34.675] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    34.675] (--) NVIDIA(GPU-0): 
[    34.675] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    34.675] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    34.675] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    34.675] (--) NVIDIA(GPU-0): 
[    34.685] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    34.685] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    34.685] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    34.685] (--) NVIDIA(GPU-0): 
[    34.686] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    34.686] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    34.686] (--) NVIDIA(GPU-0): 
[    34.686] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    34.686] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    34.686] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    34.686] (--) NVIDIA(GPU-0): 
[    34.697] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    34.697] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    34.697] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    34.697] (--) NVIDIA(GPU-0): 
[    58.157] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    58.157] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    58.157] (--) NVIDIA(GPU-0): 
[    58.157] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    58.157] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    58.157] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    58.157] (--) NVIDIA(GPU-0): 
[    58.167] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    58.167] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    58.167] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    58.167] (--) NVIDIA(GPU-0): 
[    58.168] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    58.168] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    58.168] (--) NVIDIA(GPU-0): 
[    58.168] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    58.168] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    58.168] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    58.168] (--) NVIDIA(GPU-0): 
[    58.178] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    58.178] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    58.178] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    58.178] (--) NVIDIA(GPU-0): 
[    61.034] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    61.035] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    61.035] (--) NVIDIA(GPU-0): 
[    61.035] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    61.035] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    61.035] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    61.035] (--) NVIDIA(GPU-0): 
[    61.045] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    61.045] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    61.045] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    61.045] (--) NVIDIA(GPU-0): 
[    61.046] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    61.046] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    61.046] (--) NVIDIA(GPU-0): 
[    61.046] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    61.046] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    61.046] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    61.046] (--) NVIDIA(GPU-0): 
[    61.056] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    61.056] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    61.056] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    61.056] (--) NVIDIA(GPU-0): 
[    62.641] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    62.641] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    62.641] (--) NVIDIA(GPU-0): 
[    62.641] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    62.641] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    62.641] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    62.641] (--) NVIDIA(GPU-0): 
[    62.651] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    62.651] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    62.651] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    62.651] (--) NVIDIA(GPU-0): 
[    62.652] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    62.652] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    62.652] (--) NVIDIA(GPU-0): 
[    62.652] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    62.652] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    62.652] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    62.652] (--) NVIDIA(GPU-0): 
[    62.663] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    62.663] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    62.663] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    62.663] (--) NVIDIA(GPU-0): 
[    62.697] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    62.697] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    62.697] (--) NVIDIA(GPU-0): 
[    62.697] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    62.697] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    62.697] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    62.697] (--) NVIDIA(GPU-0): 
[    62.707] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    62.707] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    62.707] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    62.707] (--) NVIDIA(GPU-0): 
[    62.708] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    62.708] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    62.708] (--) NVIDIA(GPU-0): 
[    62.708] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    62.708] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    62.708] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    62.708] (--) NVIDIA(GPU-0): 
[    62.719] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    62.719] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    62.719] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    62.719] (--) NVIDIA(GPU-0): 
[    63.117] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    63.117] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    63.117] (--) NVIDIA(GPU-0): 
[    63.117] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    63.117] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    63.117] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    63.117] (--) NVIDIA(GPU-0): 
[    63.128] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    63.128] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    63.128] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    63.128] (--) NVIDIA(GPU-0): 
[    63.129] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    63.129] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    63.129] (--) NVIDIA(GPU-0): 
[    63.129] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    63.129] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    63.129] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    63.129] (--) NVIDIA(GPU-0): 
[    63.139] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    63.139] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    63.139] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    63.139] (--) NVIDIA(GPU-0): 
[    71.317] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    71.317] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    71.317] (--) NVIDIA(GPU-0): 
[    71.317] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    71.317] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    71.317] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    71.317] (--) NVIDIA(GPU-0): 
[    71.327] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    71.327] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    71.327] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    71.327] (--) NVIDIA(GPU-0): 
[    71.328] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    71.328] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    71.328] (--) NVIDIA(GPU-0): 
[    71.328] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    71.328] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    71.328] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    71.328] (--) NVIDIA(GPU-0): 
[    71.338] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    71.338] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    71.338] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    71.338] (--) NVIDIA(GPU-0): 
[    71.409] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    71.409] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    71.409] (--) NVIDIA(GPU-0): 
[    71.409] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    71.409] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    71.409] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    71.409] (--) NVIDIA(GPU-0): 
[    71.419] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    71.419] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    71.419] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    71.419] (--) NVIDIA(GPU-0): 
[    71.420] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    71.420] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    71.420] (--) NVIDIA(GPU-0): 
[    71.420] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    71.420] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    71.420] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    71.420] (--) NVIDIA(GPU-0): 
[    71.430] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    71.430] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    71.430] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    71.430] (--) NVIDIA(GPU-0): 
[    72.330] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    72.331] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    72.331] (--) NVIDIA(GPU-0): 
[    72.331] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    72.331] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    72.331] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    72.331] (--) NVIDIA(GPU-0): 
[    72.341] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    72.341] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    72.341] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    72.341] (--) NVIDIA(GPU-0): 
[    72.342] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    72.342] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    72.342] (--) NVIDIA(GPU-0): 
[    72.342] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    72.342] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    72.342] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    72.342] (--) NVIDIA(GPU-0): 
[    72.352] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    72.352] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    72.352] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    72.352] (--) NVIDIA(GPU-0): 
[    74.169] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    74.169] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    74.169] (--) NVIDIA(GPU-0): 
[    74.169] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    74.169] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    74.169] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    74.169] (--) NVIDIA(GPU-0): 
[    74.179] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    74.179] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    74.179] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    74.179] (--) NVIDIA(GPU-0): 
[    74.180] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    74.180] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    74.180] (--) NVIDIA(GPU-0): 
[    74.180] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    74.180] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    74.180] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    74.180] (--) NVIDIA(GPU-0): 
[    74.190] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    74.190] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    74.190] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    74.190] (--) NVIDIA(GPU-0): 
[    74.315] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    74.315] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    74.315] (--) NVIDIA(GPU-0): 
[    74.315] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    74.315] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    74.315] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    74.315] (--) NVIDIA(GPU-0): 
[    74.326] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    74.326] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    74.326] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    74.326] (--) NVIDIA(GPU-0): 
[    75.473] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.473] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.473] (--) NVIDIA(GPU-0): 
[    75.473] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.473] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.473] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.473] (--) NVIDIA(GPU-0): 
[    75.484] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.484] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.484] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.484] (--) NVIDIA(GPU-0): 
[    75.485] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.485] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.485] (--) NVIDIA(GPU-0): 
[    75.485] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.485] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.485] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.485] (--) NVIDIA(GPU-0): 
[    75.495] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.495] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.495] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.495] (--) NVIDIA(GPU-0): 
[    75.496] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.496] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.496] (--) NVIDIA(GPU-0): 
[    75.496] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.496] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.496] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.496] (--) NVIDIA(GPU-0): 
[    75.506] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.506] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.506] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.506] (--) NVIDIA(GPU-0): 
[    75.507] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.507] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.507] (--) NVIDIA(GPU-0): 
[    75.507] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.507] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.507] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.507] (--) NVIDIA(GPU-0): 
[    75.517] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.517] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.517] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.517] (--) NVIDIA(GPU-0): 
[    75.518] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.518] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.518] (--) NVIDIA(GPU-0): 
[    75.518] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.518] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.518] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.518] (--) NVIDIA(GPU-0): 
[    75.528] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.528] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.528] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.528] (--) NVIDIA(GPU-0): 
[    75.529] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.529] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.529] (--) NVIDIA(GPU-0): 
[    75.529] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.529] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.529] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.529] (--) NVIDIA(GPU-0): 
[    75.539] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.539] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.539] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.540] (--) NVIDIA(GPU-0): 
[    75.540] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.540] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.540] (--) NVIDIA(GPU-0): 
[    75.541] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.541] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.541] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.541] (--) NVIDIA(GPU-0): 
[    75.551] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.551] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.551] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.551] (--) NVIDIA(GPU-0): 
[    75.552] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.552] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.552] (--) NVIDIA(GPU-0): 
[    75.552] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.552] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.552] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.552] (--) NVIDIA(GPU-0): 
[    75.562] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.562] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.562] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.562] (--) NVIDIA(GPU-0): 
[    75.563] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.563] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.563] (--) NVIDIA(GPU-0): 
[    75.563] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.563] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.563] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.563] (--) NVIDIA(GPU-0): 
[    75.573] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.573] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.573] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.573] (--) NVIDIA(GPU-0): 
[    75.574] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.574] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.574] (--) NVIDIA(GPU-0): 
[    75.574] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.574] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.574] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.574] (--) NVIDIA(GPU-0): 
[    75.584] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.584] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.584] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.584] (--) NVIDIA(GPU-0): 
[    75.585] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.585] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.585] (--) NVIDIA(GPU-0): 
[    75.585] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.585] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.585] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.585] (--) NVIDIA(GPU-0): 
[    75.595] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.595] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.595] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.595] (--) NVIDIA(GPU-0): 
[    75.596] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    75.596] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    75.596] (--) NVIDIA(GPU-0): 
[    75.596] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    75.596] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    75.596] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    75.596] (--) NVIDIA(GPU-0): 
[    75.606] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    75.606] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    75.606] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    75.606] (--) NVIDIA(GPU-0): 
[    77.079] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    77.079] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    77.079] (--) NVIDIA(GPU-0): 
[    77.079] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    77.079] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    77.079] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    77.079] (--) NVIDIA(GPU-0): 
[    77.089] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    77.089] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    77.089] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    77.089] (--) NVIDIA(GPU-0): 
[    77.090] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    77.090] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    77.090] (--) NVIDIA(GPU-0): 
[    77.090] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    77.090] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    77.090] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    77.090] (--) NVIDIA(GPU-0): 
[    77.100] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    77.100] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    77.100] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    77.100] (--) NVIDIA(GPU-0): 
[    78.950] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    78.950] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    78.950] (--) NVIDIA(GPU-0): 
[    78.950] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    78.950] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    78.950] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    78.950] (--) NVIDIA(GPU-0): 
[    78.960] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    78.960] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    78.960] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    78.960] (--) NVIDIA(GPU-0): 
[    78.961] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    78.961] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    78.961] (--) NVIDIA(GPU-0): 
[    78.961] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    78.961] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    78.961] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    78.961] (--) NVIDIA(GPU-0): 
[    78.972] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    78.972] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    78.972] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    78.972] (--) NVIDIA(GPU-0): 
[    79.849] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    79.849] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    79.849] (--) NVIDIA(GPU-0): 
[    79.849] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    79.849] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    79.849] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    79.849] (--) NVIDIA(GPU-0): 
[    79.860] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    79.860] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    79.860] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    79.860] (--) NVIDIA(GPU-0): 
[    79.860] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    79.860] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    79.860] (--) NVIDIA(GPU-0): 
[    79.861] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    79.861] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    79.861] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    79.861] (--) NVIDIA(GPU-0): 
[    79.871] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    79.871] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    79.871] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    79.871] (--) NVIDIA(GPU-0): 
[    81.095] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.095] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.095] (--) NVIDIA(GPU-0): 
[    81.095] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.095] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.095] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.095] (--) NVIDIA(GPU-0): 
[    81.105] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.105] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.105] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.105] (--) NVIDIA(GPU-0): 
[    81.107] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.107] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.107] (--) NVIDIA(GPU-0): 
[    81.107] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.107] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.107] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.107] (--) NVIDIA(GPU-0): 
[    81.117] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.117] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.117] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.117] (--) NVIDIA(GPU-0): 
[    81.138] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.138] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.138] (--) NVIDIA(GPU-0): 
[    81.138] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.138] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.138] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.138] (--) NVIDIA(GPU-0): 
[    81.148] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.148] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.148] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.148] (--) NVIDIA(GPU-0): 
[    81.150] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.150] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.150] (--) NVIDIA(GPU-0): 
[    81.150] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.150] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.150] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.150] (--) NVIDIA(GPU-0): 
[    81.160] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.160] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.160] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.160] (--) NVIDIA(GPU-0): 
[    81.200] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.200] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.200] (--) NVIDIA(GPU-0): 
[    81.200] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.200] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.200] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.200] (--) NVIDIA(GPU-0): 
[    81.212] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.212] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.212] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.212] (--) NVIDIA(GPU-0): 
[    81.214] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.214] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.214] (--) NVIDIA(GPU-0): 
[    81.214] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.214] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.214] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.214] (--) NVIDIA(GPU-0): 
[    81.225] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.225] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.225] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.225] (--) NVIDIA(GPU-0): 
[    81.312] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.312] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.312] (--) NVIDIA(GPU-0): 
[    81.312] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.312] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.312] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.312] (--) NVIDIA(GPU-0): 
[    81.323] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.323] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.323] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.323] (--) NVIDIA(GPU-0): 
[    81.324] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    81.324] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    81.324] (--) NVIDIA(GPU-0): 
[    81.324] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    81.324] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    81.324] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    81.324] (--) NVIDIA(GPU-0): 
[    81.334] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    81.334] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    81.334] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    81.334] (--) NVIDIA(GPU-0): 
[    82.535] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    82.535] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    82.535] (--) NVIDIA(GPU-0): 
[    82.535] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    82.535] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    82.535] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    82.535] (--) NVIDIA(GPU-0): 
[    82.545] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    82.545] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    82.545] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    82.545] (--) NVIDIA(GPU-0): 
[    82.546] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    82.546] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    82.546] (--) NVIDIA(GPU-0): 
[    82.546] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    82.546] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    82.546] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    82.546] (--) NVIDIA(GPU-0): 
[    82.557] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    82.557] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    82.557] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    82.557] (--) NVIDIA(GPU-0): 
[    82.823] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    82.823] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    82.823] (--) NVIDIA(GPU-0): 
[    82.823] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    82.823] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    82.823] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    82.823] (--) NVIDIA(GPU-0): 
[    82.833] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    82.833] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    82.833] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    82.833] (--) NVIDIA(GPU-0): 
[    82.834] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    82.834] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    82.834] (--) NVIDIA(GPU-0): 
[    82.834] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    82.834] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    82.834] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    82.834] (--) NVIDIA(GPU-0): 
[    82.844] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    82.844] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    82.844] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    82.844] (--) NVIDIA(GPU-0): 
[    83.515] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    83.515] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    83.515] (--) NVIDIA(GPU-0): 
[    83.515] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    83.515] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    83.515] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    83.515] (--) NVIDIA(GPU-0): 
[    83.525] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    83.525] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    83.525] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    83.525] (--) NVIDIA(GPU-0): 
[    83.527] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    83.527] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    83.527] (--) NVIDIA(GPU-0): 
[    83.527] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    83.527] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    83.527] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    83.527] (--) NVIDIA(GPU-0): 
[    83.537] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    83.537] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    83.537] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    83.537] (--) NVIDIA(GPU-0): 
[    84.929] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    84.929] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    84.929] (--) NVIDIA(GPU-0): 
[    84.929] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    84.929] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    84.929] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    84.929] (--) NVIDIA(GPU-0): 
[    84.939] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    84.939] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    84.939] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    84.939] (--) NVIDIA(GPU-0): 
[    90.245] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    90.245] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    90.245] (--) NVIDIA(GPU-0): 
[    90.245] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    90.245] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    90.245] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    90.245] (--) NVIDIA(GPU-0): 
[    90.255] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    90.255] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    90.255] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    90.255] (--) NVIDIA(GPU-0): 
[    90.256] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    90.256] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    90.256] (--) NVIDIA(GPU-0): 
[    90.256] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    90.256] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    90.256] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    90.256] (--) NVIDIA(GPU-0): 
[    90.266] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    90.266] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    90.266] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    90.266] (--) NVIDIA(GPU-0): 
[    90.739] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    90.739] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    90.739] (--) NVIDIA(GPU-0): 
[    90.739] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    90.739] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    90.739] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    90.739] (--) NVIDIA(GPU-0): 
[    90.749] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    90.749] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    90.749] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    90.749] (--) NVIDIA(GPU-0): 
[    90.750] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    90.750] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    90.750] (--) NVIDIA(GPU-0): 
[    90.750] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    90.750] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    90.750] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    90.750] (--) NVIDIA(GPU-0): 
[    90.760] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    90.760] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    90.760] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    90.760] (--) NVIDIA(GPU-0): 
[    90.770] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    90.770] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    90.770] (--) NVIDIA(GPU-0): 
[    90.770] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    90.770] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    90.770] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    90.770] (--) NVIDIA(GPU-0): 
[    90.780] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    90.780] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    90.780] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    90.780] (--) NVIDIA(GPU-0): 
[    94.001] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    94.001] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    94.001] (--) NVIDIA(GPU-0): 
[    94.001] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    94.001] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    94.001] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    94.001] (--) NVIDIA(GPU-0): 
[    94.011] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    94.011] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    94.011] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    94.011] (--) NVIDIA(GPU-0): 
[    94.013] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    94.013] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    94.013] (--) NVIDIA(GPU-0): 
[    94.013] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    94.013] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    94.013] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    94.013] (--) NVIDIA(GPU-0): 
[    94.023] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    94.023] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    94.023] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    94.023] (--) NVIDIA(GPU-0): 
[    94.505] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    94.505] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    94.505] (--) NVIDIA(GPU-0): 
[    94.505] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    94.505] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    94.505] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    94.505] (--) NVIDIA(GPU-0): 
[    94.515] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    94.515] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    94.515] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    94.515] (--) NVIDIA(GPU-0): 
[    94.516] (--) NVIDIA(GPU-0): CRT-0: disconnected
[    94.516] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[    94.516] (--) NVIDIA(GPU-0): 
[    94.516] (--) NVIDIA(GPU-0): DFP-0: disconnected
[    94.516] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[    94.516] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[    94.516] (--) NVIDIA(GPU-0): 
[    94.526] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[    94.526] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[    94.526] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[    94.526] (--) NVIDIA(GPU-0): 
[   102.569] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   102.569] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   102.569] (--) NVIDIA(GPU-0): 
[   102.569] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   102.569] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   102.569] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   102.569] (--) NVIDIA(GPU-0): 
[   102.580] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   102.580] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   102.580] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   102.580] (--) NVIDIA(GPU-0): 
[   102.581] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   102.581] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   102.581] (--) NVIDIA(GPU-0): 
[   102.581] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   102.581] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   102.581] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   102.581] (--) NVIDIA(GPU-0): 
[   102.591] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   102.591] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   102.591] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   102.591] (--) NVIDIA(GPU-0): 
[   102.593] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   102.593] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   102.593] (--) NVIDIA(GPU-0): 
[   102.593] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   102.593] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   102.593] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   102.593] (--) NVIDIA(GPU-0): 
[   102.604] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   102.604] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   102.604] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   102.604] (--) NVIDIA(GPU-0): 
[   102.605] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   102.605] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   102.605] (--) NVIDIA(GPU-0): 
[   102.605] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   102.605] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   102.605] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   102.605] (--) NVIDIA(GPU-0): 
[   102.615] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   102.615] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   102.615] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   102.615] (--) NVIDIA(GPU-0): 
[   103.172] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   103.172] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   103.172] (--) NVIDIA(GPU-0): 
[   103.172] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   103.172] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   103.172] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   103.172] (--) NVIDIA(GPU-0): 
[   103.182] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   103.182] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   103.182] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   103.182] (--) NVIDIA(GPU-0): 
[   103.184] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   103.184] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   103.184] (--) NVIDIA(GPU-0): 
[   103.184] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   103.184] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   103.184] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   103.184] (--) NVIDIA(GPU-0): 
[   103.194] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   103.194] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   103.194] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   103.194] (--) NVIDIA(GPU-0): 
[   103.204] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   103.204] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   103.204] (--) NVIDIA(GPU-0): 
[   103.204] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   103.204] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   103.204] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   103.204] (--) NVIDIA(GPU-0): 
[   103.214] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   103.214] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   103.214] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   103.214] (--) NVIDIA(GPU-0): 
[   106.797] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   106.797] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   106.797] (--) NVIDIA(GPU-0): 
[   106.798] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   106.798] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   106.798] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   106.798] (--) NVIDIA(GPU-0): 
[   106.808] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   106.808] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   106.808] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   106.808] (--) NVIDIA(GPU-0): 
[   106.809] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   106.809] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   106.809] (--) NVIDIA(GPU-0): 
[   106.809] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   106.809] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   106.809] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   106.809] (--) NVIDIA(GPU-0): 
[   106.820] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   106.820] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   106.820] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   106.820] (--) NVIDIA(GPU-0): 
[   106.834] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   106.835] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   106.835] (--) NVIDIA(GPU-0): 
[   106.835] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   106.835] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   106.835] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   106.835] (--) NVIDIA(GPU-0): 
[   106.858] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   106.858] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   106.858] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   106.858] (--) NVIDIA(GPU-0): 
[   106.880] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   106.880] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   106.880] (--) NVIDIA(GPU-0): 
[   106.880] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   106.880] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   106.880] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   106.880] (--) NVIDIA(GPU-0): 
[   106.890] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   106.890] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   106.890] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   106.890] (--) NVIDIA(GPU-0): 
[   107.560] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   107.560] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   107.560] (--) NVIDIA(GPU-0): 
[   107.560] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   107.560] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   107.560] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   107.560] (--) NVIDIA(GPU-0): 
[   107.571] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   107.571] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   107.571] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   107.571] (--) NVIDIA(GPU-0): 
[   107.572] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   107.572] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   107.572] (--) NVIDIA(GPU-0): 
[   107.572] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   107.572] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   107.572] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   107.572] (--) NVIDIA(GPU-0): 
[   107.582] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   107.582] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   107.582] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   107.582] (--) NVIDIA(GPU-0): 
[   107.593] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   107.593] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   107.593] (--) NVIDIA(GPU-0): 
[   107.593] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   107.593] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   107.593] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   107.593] (--) NVIDIA(GPU-0): 
[   107.603] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   107.603] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   107.603] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   107.603] (--) NVIDIA(GPU-0): 
[   109.074] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   109.074] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   109.074] (--) NVIDIA(GPU-0): 
[   109.074] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   109.074] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   109.074] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   109.074] (--) NVIDIA(GPU-0): 
[   109.084] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   109.084] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   109.084] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   109.084] (--) NVIDIA(GPU-0): 
[   109.086] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   109.086] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   109.086] (--) NVIDIA(GPU-0): 
[   109.086] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   109.086] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   109.086] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   109.086] (--) NVIDIA(GPU-0): 
[   109.096] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   109.096] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   109.096] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   109.096] (--) NVIDIA(GPU-0): 
[   188.651] (II) Open ACPI successful (/var/run/acpid.socket)
[   188.742] (II) NVIDIA(0): Setting mode "DFP-1:nvidia-auto-select"
[   188.786] (--) NVIDIA(GPU-0): CRT-0: disconnected
[   188.786] (--) NVIDIA(GPU-0): CRT-0: 400.0 MHz maximum pixel clock
[   188.786] (--) NVIDIA(GPU-0): 
[   188.801] (--) NVIDIA(GPU-0): DFP-0: disconnected
[   188.801] (--) NVIDIA(GPU-0): DFP-0: Internal TMDS
[   188.801] (--) NVIDIA(GPU-0): DFP-0: 330.0 MHz maximum pixel clock
[   188.801] (--) NVIDIA(GPU-0): 
[   188.812] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): connected
[   188.812] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): Internal TMDS
[   188.812] (--) NVIDIA(GPU-0): DELL U2410 (DFP-1): 340.0 MHz maximum pixel clock
[   188.812] (--) NVIDIA(GPU-0): 
```
