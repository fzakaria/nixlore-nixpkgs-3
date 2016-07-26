From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapiIntel driver broken with unstable
Date: Tue, 26 Jul 2016 01:11:40 +0000
Message-ID: <17264.c235134002@nixpkgs.nixlore.dev>
In-Reply-To: <17264@nixpkgs.nixlore.dev>
References: <17264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17264#issuecomment-235134002
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xorg.log for reference:
```
Jul 24 17:47:24 nixos systemd[1]: Starting X11 Server...
Jul 24 17:47:24 nixos systemd[1]: Started X11 Server.
Jul 24 17:47:24 nixos display-manager[805]: /nix/store/0mcgw7fybrgnsbl6dqg4j48zv5wnkc90-xsession 'none + xmonad' - none + xmonad
Jul 24 17:47:24 nixos display-manager[805]: /nix/store/p6rs8pd9s6pya06d42bs3y8xrcgix4kw-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Jul 24 17:47:24 nixos display-manager[805]: X.Org X Server 1.18.3
Jul 24 17:47:24 nixos display-manager[805]: Release Date: 2016-04-04
Jul 24 17:47:24 nixos display-manager[805]: X Protocol Version 11, Revision 0
Jul 24 17:47:24 nixos display-manager[805]: Build Operating System: Linux 4.4.14 x86_64
Jul 24 17:47:24 nixos display-manager[805]: Current Operating System: Linux nixos 4.6.4 #1-NixOS SMP Mon Jul 11 16:30:07 UTC 2016 x86_64
Jul 24 17:47:24 nixos display-manager[805]: Kernel command line: initrd=\efi\nixos\8mrh1c4n5dpidpa2d6hj3vbz4rjkjcwj-initrd-initrd.efi systemConfig=/nix/store/w1kgx4y1jflmib3rzlkqln5cdavg2kjy-nixos-system-nixos-16.09pre87381.ddb7588 init=/nix/store/w1kgx4y1jflmib3rzlkqln5cdavg2kjy-nixos-system-nixos-16.09pre87381.ddb7588/init loglevel=4
Jul 24 17:47:24 nixos display-manager[805]: Build Date: 22 July 2016  06:42:01AM
Jul 24 17:47:24 nixos display-manager[805]:  
Jul 24 17:47:24 nixos display-manager[805]: Current version of pixman: 0.34.0
Jul 24 17:47:24 nixos display-manager[805]:         Before reporting problems, check http://wiki.x.org
Jul 24 17:47:24 nixos display-manager[805]:         to make sure that you have the latest version.
Jul 24 17:47:24 nixos display-manager[805]: Markers: (--) probed, (**) from config file, (==) default setting,
Jul 24 17:47:24 nixos display-manager[805]:         (++) from command line, (!!) notice, (II) informational,
Jul 24 17:47:24 nixos display-manager[805]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jul 24 17:47:24 nixos display-manager[805]: (++) Log file: "/dev/null", Time: Sun Jul 24 17:47:24 2016
Jul 24 17:47:24 nixos display-manager[805]: (++) Using config file: "/nix/store/64lk8n3gq5nqcz9nm0vbpianzj4bplc1-xserver.conf"
Jul 24 17:47:24 nixos display-manager[805]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jul 24 17:47:24 nixos display-manager[805]: (==) Using system config directory "/nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/share/X11/xorg.conf.d"
Jul 24 17:47:24 nixos display-manager[805]: (==) ServerLayout "Layout[all]"
Jul 24 17:47:24 nixos display-manager[805]: (**) |-->Screen "Screen-intel[0]" (0)
Jul 24 17:47:24 nixos display-manager[805]: (**) |   |-->Monitor "<default monitor>"
Jul 24 17:47:24 nixos display-manager[805]: (**) |   |-->Device "Device-intel[0]"
Jul 24 17:47:24 nixos display-manager[805]: (==) No monitor specified for screen "Screen-intel[0]".
Jul 24 17:47:24 nixos display-manager[805]:         Using a default monitor configuration.
Jul 24 17:47:24 nixos display-manager[805]: (**) |-->Screen "Screen-modesetting[0]" (1)
Jul 24 17:47:24 nixos display-manager[805]: (**) |   |-->Monitor "<default monitor>"
Jul 24 17:47:24 nixos display-manager[805]: (**) |   |-->Device "Device-modesetting[0]"
Jul 24 17:47:24 nixos display-manager[805]: (==) No monitor specified for screen "Screen-modesetting[0]".
Jul 24 17:47:24 nixos display-manager[805]:         Using a default monitor configuration.
Jul 24 17:47:24 nixos display-manager[805]: (**) Option "DontZap" "on"
Jul 24 17:47:24 nixos display-manager[805]: (**) Option "AllowMouseOpenFail" "on"
Jul 24 17:47:24 nixos display-manager[805]: (==) Automatically adding devices
Jul 24 17:47:24 nixos display-manager[805]: (==) Automatically enabling devices
Jul 24 17:47:24 nixos display-manager[805]: (==) Automatically adding GPU devices
Jul 24 17:47:24 nixos display-manager[805]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jul 24 17:47:24 nixos display-manager[805]: (**) FontPath set to:
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/79ajjli7vbc8gf4x6hcchq2hz85z2y4z-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/c80ab8w3hv24n7qk890s4knka9vxqlij-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/m4ixssbwgrk6wj1m3r6wjk1ivzkdy24y-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/h627bxkc276h2a92lkx8y5454wgyk5lc-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/5jzsnic49a2hq8h3agl1wkd8s85949lm-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/flpvnxgb9z85dn81pnqjr04d4abwv5in-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/a0wbiwg7icpfhl6pb1ks9bjvskffpyp0-unifont-9.0.01/share/fonts,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/0qzz2wlppd3gjdlmqla01jx5p03ygn3y-terminus-font-4.40/share/fonts/terminus,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/ym7mhnqarnhjziirpj52f3m300k46b06-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jul 24 17:47:24 nixos display-manager[805]:         /nix/store/hj8cdzpm8lnf467ck7accq2h4kmqs6k0-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jul 24 17:47:24 nixos display-manager[805]: (**) ModulePath set to "/nix/store/23yx7p66c0dm8mka7rsfg9yi0id1wnr9-xf86-video-intel-2016-05-22/lib,/nix/store/23yx7p66c0dm8mka7rsfg9yi0id1wnr9-xf86-video-intel-2016-05-22/lib/xorg/modules/drivers,/nix/store/gl7ia1slyrrfq8lhnrdgi1daxm25hafh-glamor-egl-0.6.0/lib,/nix/store/gl7ia1slyrrfq8lhnrdgi1daxm25hafh-glamor-egl-0.6.0/lib/xorg/modules,/nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/lib/xorg/modules,/nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/lib/xorg/modules/drivers,/nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/lib/xorg/modules/extensions,/nix/store/3g0lk7b4pfllhjqd5z4dll3w25pv8miy-xf86-input-evdev-2.10.2/lib/xorg/modules/input,/nix/store/8nhphgng9sc8x7mrf9zs7d0jzr6c4gww-xf86-input-libinput-0.19.0/lib/xorg/modules/input"
Jul 24 17:47:24 nixos display-manager[805]: (II) The server relies on udev to provide the list of input devices.
Jul 24 17:47:24 nixos display-manager[805]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jul 24 17:47:24 nixos display-manager[805]: (II) Loader magic: 0x80e620
Jul 24 17:47:24 nixos display-manager[805]: (II) Module ABI versions:
Jul 24 17:47:24 nixos display-manager[805]:         X.Org ANSI C Emulation: 0.4
Jul 24 17:47:24 nixos display-manager[805]:         X.Org Video Driver: 20.0
Jul 24 17:47:24 nixos display-manager[805]:         X.Org XInput driver : 22.1
Jul 24 17:47:24 nixos display-manager[805]:         X.Org Server Extension : 9.0
Jul 24 17:47:24 nixos display-manager[805]: (++) using VT number 7
Jul 24 17:47:24 nixos display-manager[805]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jul 24 17:47:24 nixos display-manager[805]: (II) xfree86: Adding drm device (/dev/dri/card0)
Jul 24 17:47:24 nixos display-manager[805]: (--) PCI:*(0:0:2:0) 8086:1916:17aa:2238 rev 7, Mem @ 0xe0000000/16777216, 0xc0000000/536870912, I/O @ 0x0000e000/64, BIOS @ 0x????????/131072
Jul 24 17:47:24 nixos display-manager[805]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Jul 24 17:47:24 nixos display-manager[805]: (II) "glx" will be loaded by default.
Jul 24 17:47:24 nixos display-manager[805]: (II) LoadModule: "glx"
Jul 24 17:47:24 nixos display-manager[805]: (II) Loading /nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/lib/xorg/modules/extensions/libglx.so
Jul 24 17:47:24 nixos display-manager[805]: (II) Module glx: vendor="X.Org Foundation"
Jul 24 17:47:24 nixos display-manager[805]:         compiled for 1.18.3, module version = 1.0.0
Jul 24 17:47:24 nixos display-manager[805]:         ABI class: X.Org Server Extension, version 9.0
Jul 24 17:47:24 nixos display-manager[805]: (==) AIGLX enabled
Jul 24 17:47:24 nixos display-manager[805]: (II) LoadModule: "intel"
Jul 24 17:47:24 nixos display-manager[805]: (II) Loading /nix/store/23yx7p66c0dm8mka7rsfg9yi0id1wnr9-xf86-video-intel-2016-05-22/lib/xorg/modules/drivers/intel_drv.so
Jul 24 17:47:24 nixos display-manager[805]: (II) Module intel: vendor="X.Org Foundation"
Jul 24 17:47:24 nixos display-manager[805]:         compiled for 1.18.3, module version = 2.99.917
Jul 24 17:47:24 nixos display-manager[805]:         Module class: X.Org Video Driver
Jul 24 17:47:24 nixos display-manager[805]:         ABI class: X.Org Video Driver, version 20.0
Jul 24 17:47:24 nixos display-manager[805]: (II) LoadModule: "modesetting"
Jul 24 17:47:24 nixos display-manager[805]: (II) Loading /nix/store/hjlgvij5nvra62lpzpryj23a7r7aacf7-xorg-server-1.18.3/lib/xorg/modules/drivers/modesetting_drv.so
Jul 24 17:47:24 nixos display-manager[805]: (II) Module modesetting: vendor="X.Org Foundation"
Jul 24 17:47:24 nixos display-manager[805]:         compiled for 1.18.3, module version = 1.18.3
Jul 24 17:47:24 nixos display-manager[805]:         Module class: X.Org Video Driver
Jul 24 17:47:24 nixos display-manager[805]:         ABI class: X.Org Video Driver, version 20.0
Jul 24 17:47:24 nixos display-manager[805]: (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
Jul 24 17:47:24 nixos display-manager[805]:         i810, i810-dc100, i810e, i815, i830M, 845G, 854, 852GM/855GM, 865G,
Jul 24 17:47:24 nixos display-manager[805]:         915G, E7221 (i915), 915GM, 945G, 945GM, 945GME, Pineview GM,
Jul 24 17:47:24 nixos display-manager[805]:         Pineview G, 965G, G35, 965Q, 946GZ, 965GM, 965GME/GLE, G33, Q35, Q33,
Jul 24 17:47:24 nixos display-manager[805]:         GM45, 4 Series, G45/G43, Q45/Q43, G41, B43
Jul 24 17:47:24 nixos display-manager[805]: (II) intel: Driver for Intel(R) HD Graphics: 2000-6000
Jul 24 17:47:24 nixos display-manager[805]: (II) intel: Driver for Intel(R) Iris(TM) Graphics: 5100, 6100
Jul 24 17:47:24 nixos display-manager[805]: (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics: 5200, 6200, P6300
Jul 24 17:47:24 nixos display-manager[805]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
Jul 24 17:47:24 nixos display-manager[805]: (II) intel(0): Using Kernel Mode Setting driver: i915, version 1.6.0 20160229
Jul 24 17:47:24 nixos display-manager[805]: (WW) Falling back to old probe method for modesetting
Jul 24 17:47:24 nixos display-manager[805]: (--) intel(0): gen9 engineering sample
Jul 24 17:47:24 nixos display-manager[805]: (--) intel(0): CPU: x86-64, sse2, sse3, ssse3, sse4.1, sse4.2, avx, avx2; using a maximum of 2 threads
Jul 24 17:47:24 nixos display-manager[805]: (II) intel(0): Creating default Display subsection in Screen section
Jul 24 17:47:24 nixos display-manager[805]:         "Screen-intel[0]" for depth/fbbpp 24/32
Jul 24 17:47:24 nixos display-manager[805]: (==) intel(0): Depth 24, (--) framebuffer bpp 32
Jul 24 17:47:24 nixos display-manager[805]: (==) intel(0): RGB weight 888
Jul 24 17:47:24 nixos display-manager[805]: (==) intel(0): Default visual is TrueColor
Jul 24 17:47:24 nixos display-manager[805]: (II) intel(0): Output eDP1 has no monitor section
```
