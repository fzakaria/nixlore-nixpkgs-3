From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run Xorg on Intel-Nvidia laptop
Date: Tue, 15 Jan 2019 17:31:36 +0000
Message-ID: <53269.c454479667@nixpkgs.nixlore.dev>
In-Reply-To: <53269@nixpkgs.nixlore.dev>
References: <53269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53269#issuecomment-454479667
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, managed to retrieve logs from the system (it still works, though without X). Adding them to the top, too (as a gist).
```
Jan 16 07:12:44: /nix/store/1r40vzpkjsfrs8rp5bimilla53i7hzil-xsession "none+i3" - none+i3
Jan 16 07:12:44: /nix/store/1r40vzpkjsfrs8rp5bimilla53i7hzil-xsession "none+i3" - none+i3
Jan 16 07:12:44: slim: Stale lockfile found, removing it
Jan 16 07:12:44: /nix/store/cryp0cvfg3lfpkx9di1gkhbwhvnriafb-xauth-1.0.10/bin/xauth:  file /var/run/slim.auth does not exist
Jan 16 07:12:44: slim: waiting for X server to begin accepting connections
Jan 16 07:12:44: X.Org X Server 1.19.6
Jan 16 07:12:44: Release Date: 2017-12-20
Jan 16 07:12:44: X Protocol Version 11, Revision 0
Jan 16 07:12:44: Build Operating System: Linux 4.14.48 x86_64
Jan 16 07:12:44: Current Operating System: Linux ckopo-nix 4.14.87 #1-NixOS SMP Sat Dec 8 12:03:41 UTC 2018 x86_64
Jan 16 07:12:44: Kernel command line: initrd=\efi\nixos\dvjlz8fdygny20y6dhhalx7s9dsyb6qd-initrd-initrd.efi systemConfig=/nix/store/68w1r26ikxw0ahfmr5f0inpisdr43dzh-nixos-system-ckopo-nix-18.03.133389.b551f89e256 init=/nix/store/68w1r26ikxw0ahfmr5f0inpisdr43dzh-nixos-system-ckopo-nix-18.03.133389.b551f89e256/init loglevel=4
Jan 16 07:12:44: Build Date: 30 August 2018  10:35:09AM
Jan 16 07:12:44:  
Jan 16 07:12:44: Current version of pixman: 0.34.0
Jan 16 07:12:44:         Before reporting problems, check http://wiki.x.org
Jan 16 07:12:44:         to make sure that you have the latest version.
Jan 16 07:12:44: Markers: (--) probed, (**) from config file, (==) default setting,
Jan 16 07:12:44:         (++) from command line, (!!) notice, (II) informational,
Jan 16 07:12:44:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 16 07:12:44: (++) Log file: "/dev/null", Time: Wed Jan 16 07:12:44 2019
Jan 16 07:12:44: (++) Using config file: "/nix/store/nhx10fhf8c20wclpr4m44v624s5qkd8q-xserver.conf"
Jan 16 07:12:44: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jan 16 07:12:44: (==) Using system config directory "/nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/share/X11/xorg.conf.d"
Jan 16 07:12:44: (==) ServerLayout "Layout[all]"
Jan 16 07:12:44: (**) |-->Screen "Screen-intel[0]" (0)
Jan 16 07:12:44: (**) |   |-->Monitor "<default monitor>"
Jan 16 07:12:44: (**) |   |-->Device "Device-intel[0]"
Jan 16 07:12:44: (==) No monitor specified for screen "Screen-intel[0]".
Jan 16 07:12:44:         Using a default monitor configuration.
Jan 16 07:12:44: (**) |-->Screen "Screen-vesa[0]" (1)
Jan 16 07:12:44: (**) |   |-->Monitor "<default monitor>"
Jan 16 07:12:44: (**) |   |-->Device "Device-vesa[0]"
Jan 16 07:12:44: (==) No monitor specified for screen "Screen-vesa[0]".
Jan 16 07:12:44:         Using a default monitor configuration.
Jan 16 07:12:44: (**) Option "DontZap" "on"
Jan 16 07:12:44: (**) Option "AllowMouseOpenFail" "on"
Jan 16 07:12:44: (==) Automatically adding devices
Jan 16 07:12:44: (==) Automatically enabling devices
Jan 16 07:12:44: (==) Automatically adding GPU devices
Jan 16 07:12:44: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jan 16 07:12:44: (**) FontPath set to:
Jan 16 07:12:44:         /nix/store/kis47rymcqx1krifs0hg029w74zim08n-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 16 07:12:44:         /nix/store/ji2h8wy9yvbhf2hcwvw4lg0g42a7vsgx-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Jan 16 07:12:44:         /nix/store/l9kdpqz78j70bc5n5q570yhs8ygi4gh8-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 16 07:12:44:         /nix/store/k2750vw7gnksvyvrz6mbmplzacjmh8rf-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jan 16 07:12:44:         /nix/store/p8z295yc4yaw922iw5vh2ndn3s3gqd63-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jan 16 07:12:44:         /nix/store/n3x8iq4k11vc7b4wzjiz108494mw22s7-unifont-10.0.06/share/fonts,
Jan 16 07:12:44:         /nix/store/ki3zppn7py2k3bqcc72xd4f433syhwnx-terminus-font-4.46/share/fonts/terminus,
Jan 16 07:12:44:         /nix/store/nl8zig6bzs8j15l47wnhp5ab5h1q9anq-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 16 07:12:44:         /nix/store/rgfks6rdg38bgl7l3x1s6kw67kfq272v-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jan 16 07:12:44: (**) ModulePath set to "/nix/store/zdymbpww462h3cx612sbgzz2yay9ygxd-xf86-video-intel-2017-10-19/lib,/nix/store/zdymbpww462h3cx612sbgzz2yay9ygxd-xf86-video-intel-2017-10-19/lib/xorg/modules/drivers,/nix/store/5ff6164p2nx387dif368km8j15ahm1j7-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers,/nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules,/nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules/drivers,/nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules/extensions,/nix/store/1wmrwh9wd2isr532nwgdya4m7cby4i0b-xf86-input-evdev-2.10.5/lib/xorg/modules/input,/nix/store/54jcnrnphzfajgahd48y9ch3cprzz61s-xf86-input-synaptics-1.9.0/lib/xorg/modules/input"
Jan 16 07:12:44: (II) The server relies on udev to provide the list of input devices.
Jan 16 07:12:44:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jan 16 07:12:44: (II) Loader magic: 0x821d40
Jan 16 07:12:44: (II) Module ABI versions:
Jan 16 07:12:44:         X.Org ANSI C Emulation: 0.4
Jan 16 07:12:44:         X.Org Video Driver: 23.0
Jan 16 07:12:44:         X.Org XInput driver : 24.1
Jan 16 07:12:44:         X.Org Server Extension : 10.0
Jan 16 07:12:44: (++) using VT number 7
Jan 16 07:12:44: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jan 16 07:12:44: (--) PCI:*(0:0:2:0) 8086:3e9b:1025:1264 rev 0, Mem @ 0xa2000000/16777216, 0xb0000000/268435456, I/O @ 0x00005000/64, BIOS @ 0x????????/131072
Jan 16 07:12:44: (--) PCI: (0:1:0:0) 10de:1c8d:1025:1265 rev 161, Mem @ 0xa3000000/16777216, 0x90000000/268435456, 0xa0000000/33554432, I/O @ 0x00004000/128, BIOS @ 0x????????/524288
Jan 16 07:12:44: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Jan 16 07:12:44: (II) "glx" will be loaded by default.
Jan 16 07:12:44: (II) LoadModule: "glx"
Jan 16 07:12:44: (II) Loading /nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules/extensions/libglx.so
Jan 16 07:12:44: (II) Module glx: vendor="X.Org Foundation"
Jan 16 07:12:44:         compiled for 1.19.6, module version = 1.0.0
Jan 16 07:12:44:         ABI class: X.Org Server Extension, version 10.0
Jan 16 07:12:44: (II) LoadModule: "intel"
Jan 16 07:12:44: (II) Loading /nix/store/zdymbpww462h3cx612sbgzz2yay9ygxd-xf86-video-intel-2017-10-19/lib/xorg/modules/drivers/intel_drv.so
Jan 16 07:12:44: (II) Module intel: vendor="X.Org Foundation"
Jan 16 07:12:44:         compiled for 1.19.6, module version = 2.99.917
Jan 16 07:12:44:         Module class: X.Org Video Driver
Jan 16 07:12:44:         ABI class: X.Org Video Driver, version 23.0
Jan 16 07:12:44: (II) LoadModule: "vesa"
Jan 16 07:12:44: (II) Loading /nix/store/5ff6164p2nx387dif368km8j15ahm1j7-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers/vesa_drv.so
Jan 16 07:12:44: (II) Module vesa: vendor="X.Org Foundation"
Jan 16 07:12:44:         compiled for 1.19.6, module version = 2.3.4
Jan 16 07:12:44:         Module class: X.Org Video Driver
Jan 16 07:12:44:         ABI class: X.Org Video Driver, version 23.0
Jan 16 07:12:44: (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
Jan 16 07:12:44:         i810, i810-dc100, i810e, i815, i830M, 845G, 854, 852GM/855GM, 865G,
Jan 16 07:12:44:         915G, E7221 (i915), 915GM, 945G, 945GM, 945GME, Pineview GM,
Jan 16 07:12:44:         Pineview G, 965G, G35, 965Q, 946GZ, 965GM, 965GME/GLE, G33, Q35, Q33,
Jan 16 07:12:44:         GM45, 4 Series, G45/G43, Q45/Q43, G41, B43
Jan 16 07:12:44: (II) intel: Driver for Intel(R) HD Graphics
Jan 16 07:12:44: (II) intel: Driver for Intel(R) Iris(TM) Graphics
Jan 16 07:12:44: (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics
Jan 16 07:12:44: (II) VESA: driver for VESA chipsets: vesa
Jan 16 07:12:44: modprobe: FATAL: Module fbcon not found in directory /run/current-system/kernel-modules/lib/modules/4.14.87
Jan 16 07:12:46: .
Jan 16 07:12:46: intel: waited 2020 ms for i915.ko driver to load
Jan 16 07:12:46: (II) Loading sub module "vbe"
Jan 16 07:12:46: (II) LoadModule: "vbe"
Jan 16 07:12:46: (II) Loading /nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules/libvbe.so
Jan 16 07:12:46: (II) Module vbe: vendor="X.Org Foundation"
Jan 16 07:12:46:         compiled for 1.19.6, module version = 1.1.0
Jan 16 07:12:46:         ABI class: X.Org Video Driver, version 23.0
Jan 16 07:12:46: (II) Loading sub module "int10"
Jan 16 07:12:46: (II) LoadModule: "int10"
Jan 16 07:12:46: (II) Loading /nix/store/10wpz550zbfvm4yldb9xqr38xbq9pkbb-xorg-server-1.19.6/lib/xorg/modules/libint10.so
Jan 16 07:12:46: (II) Module int10: vendor="X.Org Foundation"
Jan 16 07:12:46:         compiled for 1.19.6, module version = 1.0.0
Jan 16 07:12:46:         ABI class: X.Org Video Driver, version 23.0
Jan 16 07:12:46: (II) VESA(0): initializing int10
Jan 16 07:12:46: (EE) VESA(0): V_BIOS address 0x0 out of range
Jan 16 07:12:46: (II) UnloadModule: "vesa"
Jan 16 07:12:46: (II) UnloadSubModule: "int10"
Jan 16 07:12:46: (II) Unloading int10
Jan 16 07:12:46: (II) UnloadSubModule: "vbe"
Jan 16 07:12:46: (II) Unloading vbe
Jan 16 07:12:46: (EE) Screen(s) found, but none have a usable configuration.
Jan 16 07:12:46: (EE)
Jan 16 07:12:46: Fatal server error:
Jan 16 07:12:46: (EE) no screens found(EE)
Jan 16 07:12:46: (EE)
Jan 16 07:12:46: Please consult the The X.Org Foundation support
Jan 16 07:12:46:          at http://wiki.x.org
Jan 16 07:12:46:  for help.
Jan 16 07:12:46: (EE) Please also check the log file at "/dev/null" for additional information.
Jan 16 07:12:46: (EE)
Jan 16 07:12:46: .(EE) Server terminated with error (1). Closing log file.
Jan 16 07:12:47: Giving up.
Jan 16 07:12:47: slim: unable to connect to X server
```
