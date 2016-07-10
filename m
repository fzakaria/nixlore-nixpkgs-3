From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Sun, 10 Jul 2016 11:45:48 +0000
Message-ID: <16641.c231584844@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231584844
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem doesn't seem to have anything to do with the `vboxmouse` module not being able to load. The following is `/var/log/X.0.log` after successfully starting xorg after the downgrade to 5.0.12. You can still see the vboxmouse module failing to load but this time we don't get the:
```
(II) vboxvideo: kernel driver found, not loading.
```
```
[     2.064] 
X.Org X Server 1.17.4
Release Date: 2015-10-28
[     2.064] X Protocol Version 11, Revision 0
[     2.064] Build Operating System: Linux 3.14.58 x86_64 
[     2.064] Current Operating System: Linux bas.van.dijk.lumi 4.4.12 #1-NixOS SMP Wed Jun 1 19:16:06 UTC 2016 x86_64
[     2.064] Kernel command line: BOOT_IMAGE=(hd0,msdos2)/nix/store/3inc0bcjmk99jrkxd6mpzjyrzrgicxwq-linux-4.4.12/bzImage systemConfig=/nix/store/fw89d6j9v9ida0xvykrsh1zlvl7bxagb-nixos-system-bas.van.dijk.lumi-16.03pre-git init=/nix/store/fw89d6j9v9ida0xvykrsh1zlvl7bxagb-nixos-system-bas.van.dijk.lumi-16.03pre-git/init audit=0 loglevel=4
[     2.064] Build Date: 07 June 2016  10:36:50PM
[     2.064]  
[     2.064] Current version of pixman: 0.34.0
[     2.064]    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
[     2.064] Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[     2.064] (++) Log file: "/var/log/X.0.log", Time: Sun Jul 10 12:43:20 2016
[     2.068] (++) Using config file: "/nix/store/5ia5zg2xgz81h46lyiiy3cczn1hy0chb-xserver.conf"
[     2.068] (==) Using system config directory "/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/share/X11/xorg.conf.d"
[     2.069] (==) ServerLayout "Layout[all]"
[     2.069] (**) |-->Screen "Screen-virtualbox[0]" (0)
[     2.069] (**) |   |-->Monitor "<default monitor>"
[     2.069] (**) |   |-->Device "Device-virtualbox[0]"
[     2.069] (==) No monitor specified for screen "Screen-virtualbox[0]".
    Using a default monitor configuration.
[     2.069] (**) |-->Input Device "VBoxMouse"
[     2.069] (**) Option "DontZap" "on"
[     2.069] (**) Option "AllowMouseOpenFail" "on"
[     2.069] (==) Automatically adding devices
[     2.069] (==) Automatically enabling devices
[     2.069] (==) Automatically adding GPU devices
[     2.083] (**) FontPath set to:
    /nix/store/w3dm3kxwypg3c8vxdhas4rq12h5274zf-terminus-font-4.40/share/fonts/terminus,
    /nix/store/rc7glsm04bv1gq9x7rp4xgc5d2pj8kmj-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
    /nix/store/bvp77xp9q21hbj072zdws6wfr4w8yv04-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/glkl0mlnk805hxcjab84d4ck18jxprkc-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
    /nix/store/mbw76v6abg11m920wwq99xw9w9ck0mjf-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/l765xy49qm8h60dljnsxffbxg4vzbmc3-font-misc-misc-1.1.2/lib/X11/fonts/misc,
    /nix/store/4nhncig549mjcga773sv49y1wpmg1s5d-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
    /nix/store/mhc53l5s92ii45m8m4vijfyigfxj6zcb-unifont-8.0.01/share/fonts,
    /nix/store/awsydg3cli87v575cg5kh7bnzapw6c9g-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/r6p9c07kbhqd3l77lcl78gmsk50p9fyp-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[     2.083] (**) ModulePath set to "/nix/store/4j6nspc2pn6vlaq83ln1qsxl4myvs82l-VirtualBox-GuestAdditions-5.0.12-4.4.12/lib,/nix/store/4j6nspc2pn6vlaq83ln1qsxl4myvs82l-VirtualBox-GuestAdditions-5.0.12-4.4.12/lib/xorg/modules/drivers,/nix/store/4j6nspc2pn6vlaq83ln1qsxl4myvs82l-VirtualBox-GuestAdditions-5.0.12-4.4.12/lib/dri,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/extensions,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/drivers,/nix/store/xv3gqprdymjkz3xzdwa884xyh939q9hg-xf86-input-evdev-2.10.1/lib/xorg/modules/input"
[     2.083] (II) The server relies on udev to provide the list of input devices.
    If no devices become available, reconfigure udev or disable AutoAddDevices.
[     2.083] (II) Loader magic: 0x80cb80
[     2.083] (II) Module ABI versions:
[     2.083]    X.Org ANSI C Emulation: 0.4
[     2.083]    X.Org Video Driver: 19.0
[     2.083]    X.Org XInput driver : 21.0
[     2.083]    X.Org Server Extension : 9.0
[     2.086] (EE) systemd-logind: failed to get session: PID 634 does not belong to any known session
[     2.086] (II) xfree86: Adding drm device (/dev/dri/card0)
[     2.088] (--) PCI:*(0:0:2:0) 80ee:beef:0000:0000 rev 0, Mem @ 0xe0000000/134217728
[     2.088] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[     2.088] (II) "glx" will be loaded by default.
[     2.088] (II) LoadModule: "glx"
[     2.093] (II) Loading /nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/extensions/libglx.so
[     2.106] (II) Module glx: vendor="X.Org Foundation"
[     2.106]    compiled for 1.17.4, module version = 1.0.0
[     2.106]    ABI class: X.Org Server Extension, version 9.0
[     2.106] (==) AIGLX enabled
[     2.106] (II) LoadModule: "vboxvideo"
[     2.106] (II) Loading /nix/store/4j6nspc2pn6vlaq83ln1qsxl4myvs82l-VirtualBox-GuestAdditions-5.0.12-4.4.12/lib/xorg/modules/drivers/vboxvideo_drv.so
[     2.107] (II) Module vboxvideo: vendor="Oracle Corporation"
[     2.107]    compiled for 1.17.0, module version = 1.0.1
[     2.107]    Module class: X.Org Video Driver
[     2.107]    ABI class: X.Org Video Driver, version 19.0
[     2.107] (**) Load address of symbol "VBOXVIDEO" is 0x7f2341797340
[     2.107] (II) LoadModule: "vboxmouse"
[     2.110] (WW) Warning, couldn't open module vboxmouse
[     2.110] (II) UnloadModule: "vboxmouse"
[     2.110] (II) Unloading vboxmouse
[     2.110] (EE) Failed to load module "vboxmouse" (module does not exist, 0)
[     2.110] (II) VBoxVideo: guest driver for VirtualBox: vbox
[     2.110] (++) using VT number 7

[     2.130] (II) VBoxVideo(0): VirtualBox guest additions video driver version 5.0.12r104815
[     2.130] (II) Loading sub module "ramdac"
[     2.130] (II) LoadModule: "ramdac"
[     2.130] (II) Module "ramdac" already built-in
[     2.130] (II) Loading sub module "fb"
[     2.130] (II) LoadModule: "fb"
[     2.130] (II) Loading /nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/libfb.so
[     2.131] (II) Module fb: vendor="X.Org Foundation"
[     2.131]    compiled for 1.17.4, module version = 1.0.0
[     2.131]    ABI class: X.Org ANSI C Emulation, version 0.4
[     2.131] (II) Loading sub module "shadowfb"
[     2.131] (II) LoadModule: "shadowfb"
[     2.131] (II) Loading /nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/libshadowfb.so
[     2.132] (II) Module shadowfb: vendor="X.Org Foundation"
[     2.132]    compiled for 1.17.4, module version = 1.0.0
[     2.132]    ABI class: X.Org ANSI C Emulation, version 0.4
[     2.132] (II) Loading sub module "vgahw"
[     2.132] (II) LoadModule: "vgahw"
[     2.133] (II) Loading /nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/libvgahw.so
[     2.133] (II) Module vgahw: vendor="X.Org Foundation"
[     2.133]    compiled for 1.17.4, module version = 0.1.0
[     2.133]    ABI class: X.Org Video Driver, version 19.0
[     2.133] (II) Loading sub module "dri2"
[     2.133] (II) LoadModule: "dri2"
[     2.133] (II) Module "dri2" already built-in
[     2.133] (II) VBoxVideo(0): Creating default Display subsection in Screen section
    "Screen-virtualbox[0]" for depth/fbbpp 24/32
[     2.133] (==) VBoxVideo(0): Depth 24, (--) framebuffer bpp 32
[     2.133] (--) VBoxVideo(0): Virtual size is 32766x32766 (pitch 32766)
[     2.133] (**) VBoxVideo(0):  Built-in mode "800x600": 29.3 MHz (scaled from 0.0 MHz), 36.4 kHz, 60.0 Hz
[     2.133] (II) VBoxVideo(0): Modeline "800x600"x0.0   29.31  800 802 804 806  600 602 604 606 (36.4 kHz b)
[     2.133] (**) VBoxVideo(0):  Built-in mode "800x600": 29.3 MHz (scaled from 0.0 MHz), 36.4 kHz, 60.0 Hz
[     2.133] (II) VBoxVideo(0): Modeline "800x600"x0.0   29.31  800 802 804 806  600 602 604 606 (36.4 kHz b)
[     2.134] (II) VBoxVideo(0): vgaHWGetIOBase: hwp->IOBase is 0x03d0
[     2.134] (==) VBoxVideo(0): RGB weight 888
[     2.134] (==) VBoxVideo(0): Default visual is TrueColor
[     2.134] (==) VBoxVideo(0): Using gamma correction (1.0, 1.0, 1.0)
[     2.134] (==) VBoxVideo(0): DPI set to (96, 96)
[     2.134] (--) Depth 24 pixmap format is 32 bpp
[     2.879] (II) VBoxVideo(0): [DRI2] Setup complete
[     2.879] (II) VBoxVideo(0): [DRI2]   DRI driver: vboxvideo
[     2.914] (II) VBoxVideo(0): Requested monitor count: 1
[     2.915] (II) VBoxVideo(0): Output VGA-0 has no monitor section
[     2.915] (II) VBoxVideo(0): Output VGA-0 has no monitor section
[     2.915] (II) VBoxVideo(0): Printing probed modes for output VGA-0
[     2.915] (II) VBoxVideo(0): Modeline "800x600"x60.0   29.31  800 802 804 806  600 602 604 606 (36.4 kHz Pb)
[     2.915] (II) VBoxVideo(0): Modeline "2560x1600"x60.0  247.26  2560 2562 2564 2566  1600 1602 1604 1606 (96.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "2560x1440"x60.0  222.63  2560 2562 2564 2566  1440 1442 1444 1446 (86.8 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "2048x1536"x60.0  190.04  2048 2050 2052 2054  1536 1538 1540 1542 (92.5 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1920x1600"x60.0  185.59  1920 1922 1924 1926  1600 1602 1604 1606 (96.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1920x1080"x60.0  125.50  1920 1922 1924 1926  1080 1082 1084 1086 (65.2 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1600x1200"x60.0  116.21  1600 1602 1604 1606  1200 1202 1204 1206 (72.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1680x1050"x60.0  106.82  1680 1682 1684 1686  1050 1052 1054 1056 (63.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1400x1050"x60.0   89.08  1400 1402 1404 1406  1050 1052 1054 1056 (63.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1280x1024"x60.0   79.47  1280 1282 1284 1286  1024 1026 1028 1030 (61.8 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "1024x768"x60.0   47.83  1024 1026 1028 1030  768 770 772 774 (46.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "800x600"x60.0   29.31  800 802 804 806  600 602 604 606 (36.4 kHz b)
[     2.915] (II) VBoxVideo(0): Modeline "640x480"x60.0   18.84  640 642 644 646  480 482 484 486 (29.2 kHz b)
[     2.915] (II) VBoxVideo(0): Output VGA-0 connected
[     2.915] (II) VBoxVideo(0): Using exact sizes for initial modes
[     2.915] (II) VBoxVideo(0): Output VGA-0 using initial mode 800x600
[     2.915] (II) VBoxVideo(0): Using default gamma of (1.0, 1.0, 1.0) unless otherwise stated.
[     2.915] (II) VBoxVideo(0): RandR 1.2 enabled, ignore the following RandR disabled message.
[     2.919] (==) VBoxVideo(0): DPMS enabled
[     2.919] (--) RandR disabled
[     2.926] (EE) AIGLX error: dlopen of /run/opengl-driver/lib/dri/vboxvideo_dri.so failed (/run/opengl-driver/lib/dri/vboxvideo_dri.so: cannot open shared object file: No such file or directory)
[     2.926] (EE) AIGLX: reverting to software rendering
[     3.032] (II) AIGLX: enabled GLX_MESA_copy_sub_buffer
[     3.032] (II) AIGLX: Loaded and initialized swrast
[     3.032] (II) GLX: Initialized DRISWRAST GL provider for screen 0
[     3.032] (II) VBoxVideo(0): Setting screen physical size to 211 x 158
[     3.162] (II) LoadModule: "vboxmouse"
[     3.162] (WW) Warning, couldn't open module vboxmouse
[     3.162] (II) UnloadModule: "vboxmouse"
[     3.162] (II) Unloading vboxmouse
[     3.162] (EE) Failed to load module "vboxmouse" (module does not exist, 0)
[     3.162] (EE) No input driver matching `vboxmouse'
[     3.165] (II) config/udev: Adding input device Power Button (/dev/input/event4)
[     3.165] (**) Power Button: Applying InputClass "evdev keyboard catchall"
[     3.165] (**) Power Button: Applying InputClass "Keyboard catchall"
[     3.165] (II) LoadModule: "evdev"
[     3.165] (II) Loading /nix/store/xv3gqprdymjkz3xzdwa884xyh939q9hg-xf86-input-evdev-2.10.1/lib/xorg/modules/input/evdev_drv.so
[     3.168] (II) Module evdev: vendor="X.Org Foundation"
[     3.168]    compiled for 1.17.4, module version = 2.10.1
[     3.168]    Module class: X.Org XInput Driver
[     3.168]    ABI class: X.Org XInput driver, version 21.0
[     3.168] (II) Using input driver 'evdev' for 'Power Button'
[     3.168] (**) Power Button: always reports core events
[     3.168] (**) evdev: Power Button: Device: "/dev/input/event4"
[     3.168] (--) evdev: Power Button: Vendor 0 Product 0x1
[     3.168] (--) evdev: Power Button: Found keys
[     3.168] (II) evdev: Power Button: Configuring as keyboard
[     3.168] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input5/event4"
[     3.168] (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
[     3.168] (**) Option "xkb_rules" "evdev"
[     3.168] (**) Option "xkb_model" "pc104"
[     3.168] (**) Option "xkb_layout" "us"
[     3.168] (WW) Option "xkb_variant" requires a string value
[     3.168] (**) Option "xkb_options" "eurosign:e"
[     3.183] (II) config/udev: Adding input device Sleep Button (/dev/input/event5)
[     3.183] (**) Sleep Button: Applying InputClass "evdev keyboard catchall"
[     3.183] (**) Sleep Button: Applying InputClass "Keyboard catchall"
[     3.183] (II) Using input driver 'evdev' for 'Sleep Button'
[     3.183] (**) Sleep Button: always reports core events
[     3.183] (**) evdev: Sleep Button: Device: "/dev/input/event5"
[     3.183] (--) evdev: Sleep Button: Vendor 0 Product 0x3
[     3.183] (--) evdev: Sleep Button: Found keys
[     3.183] (II) evdev: Sleep Button: Configuring as keyboard
[     3.183] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSLPBN:00/input/input6/event5"
[     3.183] (II) XINPUT: Adding extended input device "Sleep Button" (type: KEYBOARD, id 7)
[     3.183] (**) Option "xkb_rules" "evdev"
[     3.183] (**) Option "xkb_model" "pc104"
[     3.183] (**) Option "xkb_layout" "us"
[     3.183] (WW) Option "xkb_variant" requires a string value
[     3.183] (**) Option "xkb_options" "eurosign:e"
[     3.183] (II) config/udev: Adding input device Video Bus (/dev/input/event3)
[     3.183] (**) Video Bus: Applying InputClass "evdev keyboard catchall"
[     3.183] (**) Video Bus: Applying InputClass "Keyboard catchall"
[     3.183] (II) Using input driver 'evdev' for 'Video Bus'
[     3.183] (**) Video Bus: always reports core events
[     3.183] (**) evdev: Video Bus: Device: "/dev/input/event3"
[     3.183] (--) evdev: Video Bus: Vendor 0 Product 0x6
[     3.183] (--) evdev: Video Bus: Found keys
[     3.183] (II) evdev: Video Bus: Configuring as keyboard
[     3.183] (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A03:00/LNXVIDEO:00/input/input4/event3"
[     3.183] (II) XINPUT: Adding extended input device "Video Bus" (type: KEYBOARD, id 8)
[     3.183] (**) Option "xkb_rules" "evdev"
[     3.183] (**) Option "xkb_model" "pc104"
[     3.183] (**) Option "xkb_layout" "us"
[     3.183] (WW) Option "xkb_variant" requires a string value
[     3.183] (**) Option "xkb_options" "eurosign:e"
[     3.184] (II) config/udev: Adding input device VirtualBox mouse integration (/dev/input/event0)
[     3.184] (**) VirtualBox mouse integration: Applying InputClass "evdev pointer catchall"
[     3.184] (II) Using input driver 'evdev' for 'VirtualBox mouse integration'
[     3.184] (**) VirtualBox mouse integration: always reports core events
[     3.184] (**) evdev: VirtualBox mouse integration: Device: "/dev/input/event0"
[     3.184] (--) evdev: VirtualBox mouse integration: Vendor 0x80ee Product 0xcafe
[     3.184] (--) evdev: VirtualBox mouse integration: Found 1 mouse buttons
[     3.184] (--) evdev: VirtualBox mouse integration: Found absolute axes
[     3.184] (--) evdev: VirtualBox mouse integration: Found x and y absolute axes
[     3.184] (--) evdev: VirtualBox mouse integration: Found absolute touchscreen
[     3.184] (II) evdev: VirtualBox mouse integration: Configuring as touchscreen
[     3.184] (**) evdev: VirtualBox mouse integration: YAxisMapping: buttons 4 and 5
[     3.184] (**) evdev: VirtualBox mouse integration: EmulateWheelButton: 4, EmulateWheelInertia: 10, EmulateWheelTimeout: 200
[     3.184] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:04.0/input/input0/event0"
[     3.184] (II) XINPUT: Adding extended input device "VirtualBox mouse integration" (type: TOUCHSCREEN, id 9)
[     3.184] (II) evdev: VirtualBox mouse integration: initialized for absolute axes.
[     3.184] (**) VirtualBox mouse integration: (accel) keeping acceleration scheme 1
[     3.184] (**) VirtualBox mouse integration: (accel) acceleration profile 0
[     3.184] (**) VirtualBox mouse integration: (accel) acceleration factor: 2.000
[     3.184] (**) VirtualBox mouse integration: (accel) acceleration threshold: 4
[     3.184] (II) config/udev: Adding input device VirtualBox mouse integration (/dev/input/js0)
[     3.184] (II) No input driver specified, ignoring this device.
[     3.184] (II) This device may have been added with another device file.
[     3.184] (II) config/udev: Adding input device VirtualBox mouse integration (/dev/input/mouse0)
[     3.184] (II) No input driver specified, ignoring this device.
[     3.184] (II) This device may have been added with another device file.
[     3.185] (II) config/udev: Adding input device VirtualBox USB Tablet (/dev/input/event2)
[     3.185] (**) VirtualBox USB Tablet: Applying InputClass "evdev pointer catchall"
[     3.185] (II) Using input driver 'evdev' for 'VirtualBox USB Tablet'
[     3.185] (**) VirtualBox USB Tablet: always reports core events
[     3.185] (**) evdev: VirtualBox USB Tablet: Device: "/dev/input/event2"
[     3.236] (--) evdev: VirtualBox USB Tablet: Vendor 0x80ee Product 0x21
[     3.236] (--) evdev: VirtualBox USB Tablet: Found 9 mouse buttons
[     3.236] (--) evdev: VirtualBox USB Tablet: Found scroll wheel(s)
[     3.236] (--) evdev: VirtualBox USB Tablet: Found relative axes
[     3.236] (--) evdev: VirtualBox USB Tablet: Found absolute axes
[     3.236] (--) evdev: VirtualBox USB Tablet: Found x and y absolute axes
[     3.236] (--) evdev: VirtualBox USB Tablet: Found absolute touchscreen
[     3.236] (II) evdev: VirtualBox USB Tablet: Configuring as touchscreen
[     3.236] (II) evdev: VirtualBox USB Tablet: Adding scrollwheel support
[     3.236] (**) evdev: VirtualBox USB Tablet: YAxisMapping: buttons 4 and 5
[     3.236] (**) evdev: VirtualBox USB Tablet: EmulateWheelButton: 4, EmulateWheelInertia: 10, EmulateWheelTimeout: 200
[     3.236] (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:0c.0/usb1/1-1/1-1:1.0/0003:80EE:0021.0001/input/input3/event2"
[     3.236] (II) XINPUT: Adding extended input device "VirtualBox USB Tablet" (type: TOUCHSCREEN, id 10)
[     3.236] (WW) evdev: VirtualBox USB Tablet: touchpads, tablets and touchscreens ignore relative axes.
[     3.236] (II) evdev: VirtualBox USB Tablet: initialized for absolute axes.
[     3.236] (**) VirtualBox USB Tablet: (accel) keeping acceleration scheme 1
[     3.236] (**) VirtualBox USB Tablet: (accel) acceleration profile 0
[     3.236] (**) VirtualBox USB Tablet: (accel) acceleration factor: 2.000
[     3.236] (**) VirtualBox USB Tablet: (accel) acceleration threshold: 4
[     3.236] (II) config/udev: Adding input device VirtualBox USB Tablet (/dev/input/js1)
[     3.236] (II) No input driver specified, ignoring this device.
[     3.236] (II) This device may have been added with another device file.
[     3.236] (II) config/udev: Adding input device VirtualBox USB Tablet (/dev/input/mouse1)
[     3.236] (II) No input driver specified, ignoring this device.
[     3.236] (II) This device may have been added with another device file.
[     3.236] (II) config/udev: Adding input device AT Translated Set 2 keyboard (/dev/input/event1)
[     3.236] (**) AT Translated Set 2 keyboard: Applying InputClass "evdev keyboard catchall"
[     3.236] (**) AT Translated Set 2 keyboard: Applying InputClass "Keyboard catchall"
[     3.236] (II) Using input driver 'evdev' for 'AT Translated Set 2 keyboard'
[     3.236] (**) AT Translated Set 2 keyboard: always reports core events
[     3.236] (**) evdev: AT Translated Set 2 keyboard: Device: "/dev/input/event1"
[     3.236] (--) evdev: AT Translated Set 2 keyboard: Vendor 0x1 Product 0x1
[     3.236] (--) evdev: AT Translated Set 2 keyboard: Found keys
[     3.236] (II) evdev: AT Translated Set 2 keyboard: Configuring as keyboard
[     3.236] (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio0/input/input1/event1"
[     3.236] (II) XINPUT: Adding extended input device "AT Translated Set 2 keyboard" (type: KEYBOARD, id 11)
[     3.236] (**) Option "xkb_rules" "evdev"
[     3.236] (**) Option "xkb_model" "pc104"
[     3.236] (**) Option "xkb_layout" "us"
[     3.236] (WW) Option "xkb_variant" requires a string value
[     3.236] (**) Option "xkb_options" "eurosign:e"
[     3.238] (II) config/udev: Adding input device ImExPS/2 Generic Explorer Mouse (/dev/input/event6)
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: Applying InputClass "evdev pointer catchall"
[     3.238] (II) Using input driver 'evdev' for 'ImExPS/2 Generic Explorer Mouse'
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: always reports core events
[     3.238] (**) evdev: ImExPS/2 Generic Explorer Mouse: Device: "/dev/input/event6"
[     3.238] (--) evdev: ImExPS/2 Generic Explorer Mouse: Vendor 0x2 Product 0x6
[     3.238] (--) evdev: ImExPS/2 Generic Explorer Mouse: Found 9 mouse buttons
[     3.238] (--) evdev: ImExPS/2 Generic Explorer Mouse: Found scroll wheel(s)
[     3.238] (--) evdev: ImExPS/2 Generic Explorer Mouse: Found relative axes
[     3.238] (--) evdev: ImExPS/2 Generic Explorer Mouse: Found x and y relative axes
[     3.238] (II) evdev: ImExPS/2 Generic Explorer Mouse: Configuring as mouse
[     3.238] (II) evdev: ImExPS/2 Generic Explorer Mouse: Adding scrollwheel support
[     3.238] (**) evdev: ImExPS/2 Generic Explorer Mouse: YAxisMapping: buttons 4 and 5
[     3.238] (**) evdev: ImExPS/2 Generic Explorer Mouse: EmulateWheelButton: 4, EmulateWheelInertia: 10, EmulateWheelTimeout: 200
[     3.238] (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input7/event6"
[     3.238] (II) XINPUT: Adding extended input device "ImExPS/2 Generic Explorer Mouse" (type: MOUSE, id 12)
[     3.238] (II) evdev: ImExPS/2 Generic Explorer Mouse: initialized for relative axes.
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: (accel) keeping acceleration scheme 1
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: (accel) acceleration profile 0
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: (accel) acceleration factor: 2.000
[     3.238] (**) ImExPS/2 Generic Explorer Mouse: (accel) acceleration threshold: 4
[     3.238] (II) config/udev: Adding input device ImExPS/2 Generic Explorer Mouse (/dev/input/mouse2)
[     3.238] (II) No input driver specified, ignoring this device.
[     3.238] (II) This device may have been added with another device file.
```
