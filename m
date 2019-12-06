From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Fri, 06 Dec 2019 04:19:01 +0000
Message-ID: <73804.c562425890@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-562425890
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the display-manager.service log:
```
-- Logs begin at Fri 2019-12-06 14:57:10 AEDT, end at Fri 2019-12-06 15:18:25 AEDT. --
Dec 06 14:57:19 formbay-ml-netboot systemd[1]: Starting X11 Server...
Dec 06 14:57:19 formbay-ml-netboot systemd[1]: Started X11 Server.
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Initializing...
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Starting...
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Logind interface found
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Adding new display on vt 7 ...
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Loading theme configuration from ""
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Display server starting...
Dec 06 14:57:20 formbay-ml-netboot sddm[2715]: Running: /nix/store/257m5l27y1kxa3d6l2rnphgw3rpx1fnc-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{84511cb5-7150-4d17-a871-8eeb52df24c3} -background none -noreset -displayfd 18 -seat seat0 vt7
Dec 06 14:57:20 formbay-ml-netboot X[2731]: X.Org X Server 1.20.5
Dec 06 14:57:20 formbay-ml-netboot X[2731]: X Protocol Version 11, Revision 0
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Build Operating System: Linux 4.19.79 x86_64
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Current Operating System: Linux formbay-ml-netboot 4.19.80 #1-NixOS SMP Thu Oct 17 20:45:44 UTC 2019 x86_64
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Kernel command line: bzImage init=/nix/store/1ndjpimay9kw8ydx0pl86xg14i2lgrx6-nixos-system-formbay-ml-netboot-19.09pre-git/init initrd=initrd loglevel=4
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Build Date: 30 May 2019  06:28:09PM
Dec 06 14:57:20 formbay-ml-netboot X[2731]:  
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Current version of pixman: 0.38.4
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         Before reporting problems, check http://wiki.x.org
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         to make sure that you have the latest version.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: Markers: (--) probed, (**) from config file, (==) default setting,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         (++) from command line, (!!) notice, (II) informational,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (++) Log file: "/dev/null", Time: Fri Dec  6 14:57:20 2019
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (++) Using config file: "/nix/store/pjwy137qapm524wffqnw1f3hq41favcj-xserver.conf"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Using system config directory "/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/share/X11/xorg.conf.d"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) ServerLayout "Layout[all]"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |-->Screen "Screen-intel[0]" (0)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |   |-->Device "Device-intel[0]"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) No monitor specified for screen "Screen-intel[0]".
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         Using a default monitor configuration.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |-->Screen "Screen-nvidia[0]" (1)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) |   |-->Device "Device-nvidia[0]"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) No monitor specified for screen "Screen-nvidia[0]".
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         Using a default monitor configuration.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) Option "DontZap" "on"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) Option "AllowMouseOpenFail" "on"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Automatically adding devices
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Automatically enabling devices
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Automatically adding GPU devices
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) FontPath set to:
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/b3c1r8xs4yyw6dajs0psr18c62gik6sb-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/jrk70qa3qg8kv3s4ichzs5ql0liww2rx-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/s8rlh3yylq8xwrsaskdkl9xys8qjdl47-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/c437rzdiv97pk2763bz8iz59pc375hq9-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/1y6y88g562l0vn56w250r01bv1b4hk8i-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/f2yan4m1zffpcdiy7ngvmnxbvz733g3d-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         /nix/store/l2v8125jcrsmfjgn5vnzll66r43m6553-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (**) ModulePath set to "/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib,/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/extensions,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/drivers,/nix/store/45fshgajgi623bshkxcl83cg384k1zdh-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/36kgspnfz3zy7f3z6yd58bgibaajnfr6-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) The server relies on udev to provide the list of input devices.
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) Loader magic: 0x626d40
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) Module ABI versions:
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         X.Org ANSI C Emulation: 0.4
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         X.Org Video Driver: 24.0
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         X.Org XInput driver : 24.1
Dec 06 14:57:20 formbay-ml-netboot X[2731]:         X.Org Server Extension : 10.0
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (++) using VT number 7
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) xfree86: Adding drm device (/dev/dri/card0)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) xfree86: Adding drm device (/dev/dri/card1)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) xfree86: Adding drm device (/dev/dri/card2)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) xfree86: Adding drm device (/dev/dri/card3)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) xfree86: Adding drm device (/dev/dri/card4)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (--) PCI:*(4@0:0:0) 1a03:2000:1043:86ed rev 65, Mem @ 0x90000000/67108864, 0x94000000/131072, I/O @ 0x00001000/128, BIOS @ 0x????????/131072
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (--) PCI: (59@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xb7000000/16777216, 0xa0000000/268435456, 0xb0000000/33554432, I/O @ 0x00007000/128, BIOS @ 0x????????/524288
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (--) PCI: (94@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xc4000000/16777216, 0x1ffe0000000/268435456, 0x1fff0000000/33554432, I/O @ 0x00009000/128, BIOS @ 0x????????/524288
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (--) PCI: (175@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xed000000/16777216, 0x2bfe0000000/268435456, 0x2bff0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (--) PCI: (216@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xfa000000/16777216, 0x2ffe0000000/268435456, 0x2fff0000000/33554432, I/O @ 0x0000f000/128, BIOS @ 0x????????/524288
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) Open ACPI successful (/var/run/acpid.socket)
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) "glx" will be loaded by default.
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) LoadModule: "glx"
Dec 06 14:57:20 formbay-ml-netboot X[2731]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions/libglx.so
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module glx: vendor="X.Org Foundation"
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         ABI class: X.Org Server Extension, version 10.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) LoadModule: "intel"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading /nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers/intel_drv.so
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module intel: vendor="X.Org Foundation"
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         compiled for 1.20.5, module version = 2.99.917
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         Module class: X.Org Video Driver
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         ABI class: X.Org Video Driver, version 24.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) LoadModule: "nvidia"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading /nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers/nvidia_drv.so
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module nvidia: vendor="NVIDIA Corporation"
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         compiled for 1.6.99.901, module version = 1.0.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         Module class: X.Org Video Driver
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         i810, i810-dc100, i810e, i815, i830M, 845G, 854, 852GM/855GM, 865G,
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         915G, E7221 (i915), 915GM, 945G, 945GM, 945GME, Pineview GM,
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         Pineview G, 965G, G35, 965Q, 946GZ, 965GM, 965GME/GLE, G33, Q35, Q33,
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         GM45, 4 Series, G45/G43, Q45/Q43, G41, B43
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) intel: Driver for Intel(R) HD Graphics
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) intel: Driver for Intel(R) Iris(TM) Graphics
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) NVIDIA dlloader X Driver  435.21  Sun Aug 25 08:17:08 CDT 2019
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading sub module "fb"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) LoadModule: "fb"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libfb.so
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module fb: vendor="X.Org Foundation"
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading sub module "wfb"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) LoadModule: "wfb"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libwfb.so
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module wfb: vendor="X.Org Foundation"
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:21 formbay-ml-netboot X[2731]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Loading sub module "ramdac"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) LoadModule: "ramdac"
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (II) Module "ramdac" already built-in
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE) No devices detected.
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE)
Dec 06 14:57:21 formbay-ml-netboot X[2731]: Fatal server error:
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE) no screens found(EE)
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE)
Dec 06 14:57:21 formbay-ml-netboot X[2731]: Please consult the The X.Org Foundation support
Dec 06 14:57:21 formbay-ml-netboot X[2731]:          at http://wiki.x.org
Dec 06 14:57:21 formbay-ml-netboot X[2731]:  for help.
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE) Please also check the log file at "/dev/null" for additional information.
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE)
Dec 06 14:57:21 formbay-ml-netboot X[2731]: (EE) Server terminated with error (1). Closing log file.
Dec 06 14:57:21 formbay-ml-netboot sddm[2715]: Failed to read display number from pipe
Dec 06 14:57:21 formbay-ml-netboot sddm[2715]: Display server failed to start. Exiting
Dec 06 14:57:21 formbay-ml-netboot systemd[1]: display-manager.service: Main process exited, code=dumped, status=6/ABRT
Dec 06 14:57:21 formbay-ml-netboot systemd[1]: display-manager.service: Failed with result 'core-dump'.
Dec 06 14:57:21 formbay-ml-netboot systemd-coredump[2827]: Process 2715 (.sddm-wrapped) of user 0 dumped core.
Dec 06 14:57:22 formbay-ml-netboot systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 06 14:57:22 formbay-ml-netboot systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
Dec 06 14:57:22 formbay-ml-netboot systemd[1]: Stopped X11 Server.
Dec 06 14:57:22 formbay-ml-netboot systemd[1]: Starting X11 Server...
Dec 06 14:57:22 formbay-ml-netboot systemd[1]: Started X11 Server.
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Initializing...
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Starting...
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Logind interface found
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Adding new display on vt 7 ...
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Loading theme configuration from ""
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Display server starting...
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Running: /nix/store/257m5l27y1kxa3d6l2rnphgw3rpx1fnc-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{a6670ebb-e61d-4a99-b6fd-c6630b4f8b8c} -background none -noreset -displayfd 18 -seat seat0 vt7
Dec 06 14:57:22 formbay-ml-netboot X[2936]: X.Org X Server 1.20.5
Dec 06 14:57:22 formbay-ml-netboot X[2936]: X Protocol Version 11, Revision 0
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Build Operating System: Linux 4.19.79 x86_64
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Current Operating System: Linux formbay-ml-netboot 4.19.80 #1-NixOS SMP Thu Oct 17 20:45:44 UTC 2019 x86_64
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Kernel command line: bzImage init=/nix/store/1ndjpimay9kw8ydx0pl86xg14i2lgrx6-nixos-system-formbay-ml-netboot-19.09pre-git/init initrd=initrd loglevel=4
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Build Date: 30 May 2019  06:28:09PM
Dec 06 14:57:22 formbay-ml-netboot X[2936]:  
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Current version of pixman: 0.38.4
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Before reporting problems, check http://wiki.x.org
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         to make sure that you have the latest version.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Markers: (--) probed, (**) from config file, (==) default setting,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         (++) from command line, (!!) notice, (II) informational,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (++) Log file: "/dev/null", Time: Fri Dec  6 14:57:22 2019
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (++) Using config file: "/nix/store/pjwy137qapm524wffqnw1f3hq41favcj-xserver.conf"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Using system config directory "/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/share/X11/xorg.conf.d"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) ServerLayout "Layout[all]"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |-->Screen "Screen-intel[0]" (0)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |   |-->Device "Device-intel[0]"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) No monitor specified for screen "Screen-intel[0]".
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Using a default monitor configuration.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |-->Screen "Screen-nvidia[0]" (1)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) |   |-->Device "Device-nvidia[0]"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) No monitor specified for screen "Screen-nvidia[0]".
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Using a default monitor configuration.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) Option "DontZap" "on"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) Option "AllowMouseOpenFail" "on"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Automatically adding devices
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Automatically enabling devices
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Automatically adding GPU devices
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) FontPath set to:
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/b3c1r8xs4yyw6dajs0psr18c62gik6sb-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/jrk70qa3qg8kv3s4ichzs5ql0liww2rx-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/s8rlh3yylq8xwrsaskdkl9xys8qjdl47-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/c437rzdiv97pk2763bz8iz59pc375hq9-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/1y6y88g562l0vn56w250r01bv1b4hk8i-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/f2yan4m1zffpcdiy7ngvmnxbvz733g3d-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         /nix/store/l2v8125jcrsmfjgn5vnzll66r43m6553-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (**) ModulePath set to "/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib,/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/extensions,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/drivers,/nix/store/45fshgajgi623bshkxcl83cg384k1zdh-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/36kgspnfz3zy7f3z6yd58bgibaajnfr6-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) The server relies on udev to provide the list of input devices.
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loader magic: 0x626d40
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module ABI versions:
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         X.Org ANSI C Emulation: 0.4
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         X.Org Video Driver: 24.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         X.Org XInput driver : 24.1
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         X.Org Server Extension : 10.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (++) using VT number 7
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) xfree86: Adding drm device (/dev/dri/card0)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) xfree86: Adding drm device (/dev/dri/card1)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) xfree86: Adding drm device (/dev/dri/card2)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) xfree86: Adding drm device (/dev/dri/card3)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) xfree86: Adding drm device (/dev/dri/card4)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (--) PCI:*(4@0:0:0) 1a03:2000:1043:86ed rev 65, Mem @ 0x90000000/67108864, 0x94000000/131072, I/O @ 0x00001000/128, BIOS @ 0x????????/131072
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (--) PCI: (59@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xb7000000/16777216, 0xa0000000/268435456, 0xb0000000/33554432, I/O @ 0x00007000/128, BIOS @ 0x????????/524288
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (--) PCI: (94@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xc4000000/16777216, 0x1ffe0000000/268435456, 0x1fff0000000/33554432, I/O @ 0x00009000/128, BIOS @ 0x????????/524288
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (--) PCI: (175@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xed000000/16777216, 0x2bfe0000000/268435456, 0x2bff0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (--) PCI: (216@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xfa000000/16777216, 0x2ffe0000000/268435456, 0x2fff0000000/33554432, I/O @ 0x0000f000/128, BIOS @ 0x????????/524288
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Open ACPI successful (/var/run/acpid.socket)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) "glx" will be loaded by default.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "glx"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions/libglx.so
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module glx: vendor="X.Org Foundation"
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         ABI class: X.Org Server Extension, version 10.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "intel"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading /nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers/intel_drv.so
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module intel: vendor="X.Org Foundation"
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         compiled for 1.20.5, module version = 2.99.917
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Module class: X.Org Video Driver
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         ABI class: X.Org Video Driver, version 24.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "nvidia"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading /nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers/nvidia_drv.so
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module nvidia: vendor="NVIDIA Corporation"
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         compiled for 1.6.99.901, module version = 1.0.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Module class: X.Org Video Driver
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         i810, i810-dc100, i810e, i815, i830M, 845G, 854, 852GM/855GM, 865G,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         915G, E7221 (i915), 915GM, 945G, 945GM, 945GME, Pineview GM,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         Pineview G, 965G, G35, 965Q, 946GZ, 965GM, 965GME/GLE, G33, Q35, Q33,
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         GM45, 4 Series, G45/G43, Q45/Q43, G41, B43
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) intel: Driver for Intel(R) HD Graphics
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) intel: Driver for Intel(R) Iris(TM) Graphics
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) NVIDIA dlloader X Driver  435.21  Sun Aug 25 08:17:08 CDT 2019
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading sub module "fb"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "fb"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libfb.so
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module fb: vendor="X.Org Foundation"
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading sub module "wfb"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "wfb"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libwfb.so
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module wfb: vendor="X.Org Foundation"
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:22 formbay-ml-netboot X[2936]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Loading sub module "ramdac"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) LoadModule: "ramdac"
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (II) Module "ramdac" already built-in
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE) No devices detected.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Fatal server error:
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE) no screens found(EE)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: Please consult the The X.Org Foundation support
Dec 06 14:57:22 formbay-ml-netboot X[2936]:          at http://wiki.x.org
Dec 06 14:57:22 formbay-ml-netboot X[2936]:  for help.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE) Please also check the log file at "/dev/null" for additional information.
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE)
Dec 06 14:57:22 formbay-ml-netboot X[2936]: (EE) Server terminated with error (1). Closing log file.
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Failed to read display number from pipe
Dec 06 14:57:22 formbay-ml-netboot sddm[2933]: Display server failed to start. Exiting
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: display-manager.service: Main process exited, code=dumped, status=6/ABRT
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: display-manager.service: Failed with result 'core-dump'.
Dec 06 14:57:23 formbay-ml-netboot systemd-coredump[2954]: Process 2933 (.sddm-wrapped) of user 0 dumped core.
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 2.
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: Stopped X11 Server.
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: Starting X11 Server...
Dec 06 14:57:23 formbay-ml-netboot systemd[1]: Started X11 Server.
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Initializing...
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Starting...
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Logind interface found
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Adding new display on vt 7 ...
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Loading theme configuration from ""
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Display server starting...
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Running: /nix/store/257m5l27y1kxa3d6l2rnphgw3rpx1fnc-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{43674bdc-0f32-495b-8bd1-27ac7c6e47ef} -background none -noreset -displayfd 18 -seat seat0 vt7
Dec 06 14:57:23 formbay-ml-netboot X[2975]: X.Org X Server 1.20.5
Dec 06 14:57:23 formbay-ml-netboot X[2975]: X Protocol Version 11, Revision 0
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Build Operating System: Linux 4.19.79 x86_64
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Current Operating System: Linux formbay-ml-netboot 4.19.80 #1-NixOS SMP Thu Oct 17 20:45:44 UTC 2019 x86_64
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Kernel command line: bzImage init=/nix/store/1ndjpimay9kw8ydx0pl86xg14i2lgrx6-nixos-system-formbay-ml-netboot-19.09pre-git/init initrd=initrd loglevel=4
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Build Date: 30 May 2019  06:28:09PM
Dec 06 14:57:23 formbay-ml-netboot X[2975]:  
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Current version of pixman: 0.38.4
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Before reporting problems, check http://wiki.x.org
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         to make sure that you have the latest version.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Markers: (--) probed, (**) from config file, (==) default setting,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         (++) from command line, (!!) notice, (II) informational,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (++) Log file: "/dev/null", Time: Fri Dec  6 14:57:23 2019
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (++) Using config file: "/nix/store/pjwy137qapm524wffqnw1f3hq41favcj-xserver.conf"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Using system config directory "/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/share/X11/xorg.conf.d"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) ServerLayout "Layout[all]"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |-->Screen "Screen-intel[0]" (0)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |   |-->Device "Device-intel[0]"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) No monitor specified for screen "Screen-intel[0]".
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Using a default monitor configuration.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |-->Screen "Screen-nvidia[0]" (1)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |   |-->Monitor "<default monitor>"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) |   |-->Device "Device-nvidia[0]"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) No monitor specified for screen "Screen-nvidia[0]".
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Using a default monitor configuration.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) Option "DontZap" "on"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) Option "AllowMouseOpenFail" "on"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Automatically adding devices
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Automatically enabling devices
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Automatically adding GPU devices
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) FontPath set to:
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/b3c1r8xs4yyw6dajs0psr18c62gik6sb-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/jrk70qa3qg8kv3s4ichzs5ql0liww2rx-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/s8rlh3yylq8xwrsaskdkl9xys8qjdl47-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/c437rzdiv97pk2763bz8iz59pc375hq9-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/1y6y88g562l0vn56w250r01bv1b4hk8i-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/f2yan4m1zffpcdiy7ngvmnxbvz733g3d-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         /nix/store/l2v8125jcrsmfjgn5vnzll66r43m6553-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (**) ModulePath set to "/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib,/nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/extensions,/nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions,/nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/drivers,/nix/store/45fshgajgi623bshkxcl83cg384k1zdh-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/36kgspnfz3zy7f3z6yd58bgibaajnfr6-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) The server relies on udev to provide the list of input devices.
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loader magic: 0x626d40
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module ABI versions:
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         X.Org ANSI C Emulation: 0.4
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         X.Org Video Driver: 24.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         X.Org XInput driver : 24.1
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         X.Org Server Extension : 10.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (++) using VT number 7
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) xfree86: Adding drm device (/dev/dri/card0)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) xfree86: Adding drm device (/dev/dri/card1)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) xfree86: Adding drm device (/dev/dri/card2)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) xfree86: Adding drm device (/dev/dri/card3)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) xfree86: Adding drm device (/dev/dri/card4)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (--) PCI:*(4@0:0:0) 1a03:2000:1043:86ed rev 65, Mem @ 0x90000000/67108864, 0x94000000/131072, I/O @ 0x00001000/128, BIOS @ 0x????????/131072
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (--) PCI: (59@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xb7000000/16777216, 0xa0000000/268435456, 0xb0000000/33554432, I/O @ 0x00007000/128, BIOS @ 0x????????/524288
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (--) PCI: (94@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xc4000000/16777216, 0x1ffe0000000/268435456, 0x1fff0000000/33554432, I/O @ 0x00009000/128, BIOS @ 0x????????/524288
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (--) PCI: (175@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xed000000/16777216, 0x2bfe0000000/268435456, 0x2bff0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (--) PCI: (216@0:0:0) 10de:1e84:1043:8715 rev 161, Mem @ 0xfa000000/16777216, 0x2ffe0000000/268435456, 0x2fff0000000/33554432, I/O @ 0x0000f000/128, BIOS @ 0x????????/524288
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Open ACPI successful (/var/run/acpid.socket)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) "glx" will be loaded by default.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "glx"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/extensions/libglx.so
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module glx: vendor="X.Org Foundation"
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         ABI class: X.Org Server Extension, version 10.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "intel"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading /nix/store/hbsvrljgivxg91cpp8pzfpxxzb6yyd13-xf86-video-intel-2018-12-03/lib/xorg/modules/drivers/intel_drv.so
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module intel: vendor="X.Org Foundation"
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         compiled for 1.20.5, module version = 2.99.917
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Module class: X.Org Video Driver
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         ABI class: X.Org Video Driver, version 24.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "nvidia"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading /nix/store/yqrfbiyzhpx94z676z4j8y3ha7vpqqxv-nvidia-x11-435.21-4.19.80-bin/lib/xorg/modules/drivers/nvidia_drv.so
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module nvidia: vendor="NVIDIA Corporation"
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         compiled for 1.6.99.901, module version = 1.0.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Module class: X.Org Video Driver
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) intel: Driver for Intel(R) Integrated Graphics Chipsets:
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         i810, i810-dc100, i810e, i815, i830M, 845G, 854, 852GM/855GM, 865G,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         915G, E7221 (i915), 915GM, 945G, 945GM, 945GME, Pineview GM,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         Pineview G, 965G, G35, 965Q, 946GZ, 965GM, 965GME/GLE, G33, Q35, Q33,
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         GM45, 4 Series, G45/G43, Q45/Q43, G41, B43
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) intel: Driver for Intel(R) HD Graphics
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) intel: Driver for Intel(R) Iris(TM) Graphics
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) intel: Driver for Intel(R) Iris(TM) Pro Graphics
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) NVIDIA dlloader X Driver  435.21  Sun Aug 25 08:17:08 CDT 2019
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading sub module "fb"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "fb"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libfb.so
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module fb: vendor="X.Org Foundation"
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading sub module "wfb"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "wfb"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading /nix/store/3mdq9nk9h40bhzx7dcs6ay35jira6xfn-xorg-server-1.20.5/lib/xorg/modules/libwfb.so
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module wfb: vendor="X.Org Foundation"
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         compiled for 1.20.5, module version = 1.0.0
Dec 06 14:57:23 formbay-ml-netboot X[2975]:         ABI class: X.Org ANSI C Emulation, version 0.4
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Loading sub module "ramdac"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) LoadModule: "ramdac"
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (II) Module "ramdac" already built-in
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE) No devices detected.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Fatal server error:
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE) no screens found(EE)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: Please consult the The X.Org Foundation support
Dec 06 14:57:23 formbay-ml-netboot X[2975]:          at http://wiki.x.org
Dec 06 14:57:23 formbay-ml-netboot X[2975]:  for help.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE) Please also check the log file at "/dev/null" for additional information.
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE)
Dec 06 14:57:23 formbay-ml-netboot X[2975]: (EE) Server terminated with error (1). Closing log file.
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Failed to read display number from pipe
Dec 06 14:57:23 formbay-ml-netboot sddm[2973]: Display server failed to start. Exiting
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Main process exited, code=dumped, status=6/ABRT
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Failed with result 'core-dump'.
Dec 06 14:57:24 formbay-ml-netboot systemd-coredump[2982]: Process 2973 (.sddm-wrapped) of user 0 dumped core.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: Stopped X11 Server.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Start request repeated too quickly.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: display-manager.service: Failed with result 'core-dump'.
Dec 06 14:57:24 formbay-ml-netboot systemd[1]: Failed to start X11 Server.
```
