From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Fri, 01 Jul 2016 11:54:09 +0000
Message-ID: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS-16.03 at revision: 2f1174b6d0959dee542b6e76c2ca88232dffc7af under virtualbox on OS X. After performing a minor NixOS upgrade about a month a go it occasionally happens that xorg can't find a device. I get this about 1 out of 3 times when booting my machine. My colleague (who's using the the same configuration and nixpkgs version) is less lucky because he never gets a working xorg anymore.

I tried upgrading virtualbox on OS X to the latest 5.0.24 but that doesn't help.

Here are the relevant logs:

`journalctl -b 0 -u display-manager`:
```
-- Logs begin at Tue 2014-11-04 19:38:48 CET, end at Fri 2016-07-01 13:16:00 CEST. --
Jul 01 13:08:58 systemd[1]: Starting X11 Server...
Jul 01 13:08:58 systemd[1]: Started X11 Server.
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'xterm' - xterm
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'xterm + xmonad' - xterm + xmonad
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'none + xmonad' - none + xmonad
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'xterm' - xterm
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'xterm + xmonad' - xterm + xmonad
Jul 01 13:08:59 display-manager-start[582]: /nix/store/1hq28dwvwhr97hirhrfpb1g9ygipac8f-xsession 'none + xmonad' - none + xmonad
Jul 01 13:08:59 display-manager-start[582]: /nix/store/yxphnsija17jc4dl6w1f8qa5yfq203g0-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Jul 01 13:08:59 display-manager-start[582]: X.Org X Server 1.17.4
Jul 01 13:08:59 display-manager-start[582]: Release Date: 2015-10-28
Jul 01 13:08:59 display-manager-start[582]: X Protocol Version 11, Revision 0
Jul 01 13:08:59 display-manager-start[582]: Build Operating System: Linux 3.14.58 x86_64
Jul 01 13:08:59 display-manager-start[582]: Current Operating System: Linux roel.van.dijk.lumi 4.4.12 #1-NixOS SMP Wed Jun 1 19:16:06 UTC 2016 x86_64
Jul 01 13:08:59 display-manager-start[582]: Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/3inc0bcjmk99jrkxd6mpzjyrzrgicxwq-linux-4.4.12/bzImage systemConfig=/nix/store/pw14rl5qi21h6h61dyclzsb11irhwjca-nixos-system-roel.van.dijk.lumi-16.03pre-git init=/nix/store/pw14rl5qi21h6h61dyclzsb11irhwjca-nixos-system-roel.van.dijk.lumi-16.03pre-git/init audit=0 loglevel=4
Jul 01 13:08:59 display-manager-start[582]: Build Date: 07 June 2016  10:36:50PM
Jul 01 13:08:59 display-manager-start[582]:  
Jul 01 13:08:59 display-manager-start[582]: Current version of pixman: 0.34.0
Jul 01 13:08:59 display-manager-start[582]:         Before reporting problems, check http://wiki.x.org
Jul 01 13:08:59 display-manager-start[582]:         to make sure that you have the latest version.
Jul 01 13:08:59 display-manager-start[582]: Markers: (--) probed, (**) from config file, (==) default setting,
Jul 01 13:08:59 display-manager-start[582]:         (++) from command line, (!!) notice, (II) informational,
Jul 01 13:08:59 display-manager-start[582]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jul 01 13:08:59 display-manager-start[582]: (++) Log file: "/var/log/X.0.log", Time: Fri Jul  1 13:08:59 2016
Jul 01 13:08:59 display-manager-start[582]: (++) Using config file: "/nix/store/b2w86h7kx421pi7x24hhqdkn2znprgll-xserver.conf"
Jul 01 13:08:59 display-manager-start[582]: (==) Using system config directory "/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/share/X11/xorg.conf.d"
Jul 01 13:08:59 display-manager-start[582]: (EE)
Jul 01 13:08:59 display-manager-start[582]: Fatal server error:
Jul 01 13:08:59 display-manager-start[582]: (EE) no screens found(EE)
Jul 01 13:08:59 display-manager-start[582]: (EE)
Jul 01 13:08:59 display-manager-start[582]: Please consult the The X.Org Foundation support
Jul 01 13:08:59 display-manager-start[582]:          at http://wiki.x.org
Jul 01 13:08:59 display-manager-start[582]:  for help.
Jul 01 13:08:59 display-manager-start[582]: (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
Jul 01 13:08:59 display-manager-start[582]: (EE)
Jul 01 13:08:59 display-manager-start[582]: (EE) Server terminated with error (1). Closing log file.
Jul 01 13:09:00 systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Jul 01 13:09:00 systemd[1]: display-manager.service: Unit entered failed state.
Jul 01 13:09:00 systemd[1]: display-manager.service: Failed with result 'exit-code'.
Jul 01 13:09:00 systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
Jul 01 13:09:00 systemd[1]: Stopped X11 Server.
```
`/var/log/X.0.log`:
```
[     9.178] 
X.Org X Server 1.17.4
Release Date: 2015-10-28
[     9.178] X Protocol Version 11, Revision 0
[     9.178] Build Operating System: Linux 3.14.58 x86_64 
[     9.178] Current Operating System: Linux roel.van.dijk.lumi 4.4.12 #1-NixOS SMP Wed Jun 1 19:16:06 UTC 2016 x86_64
[     9.178] Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/3inc0bcjmk99jrkxd6mpzjyrzrgicxwq-linux-4.4.12/bzImage systemConfig=/nix/store/pw14rl5qi21h6h61dyclzsb11irhwjca-nixos-system-roel.van.dijk.lumi-16.03pre-git init=/nix/store/pw14rl5qi21h6h61dyclzsb11irhwjca-nixos-system-roel.van.dijk.lumi-16.03pre-git/init audit=0 loglevel=4
[     9.178] Build Date: 07 June 2016  10:36:50PM
[     9.178]  
[     9.178] Current version of pixman: 0.34.0
[     9.178]    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
[     9.178] Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[     9.178] (++) Log file: "/var/log/X.0.log", Time: Fri Jul  1 13:09:05 2016
[     9.178] (++) Using config file: "/nix/store/b2w86h7kx421pi7x24hhqdkn2znprgll-xserver.conf"
[     9.178] (==) Using system config directory "/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/share/X11/xorg.conf.d"
[     9.178] (==) ServerLayout "Layout[all]"
[     9.178] (**) |-->Screen "Screen-virtualbox[0]" (0)
[     9.178] (**) |   |-->Monitor "<default monitor>"
[     9.178] (**) |   |-->Device "Device-virtualbox[0]"
[     9.178] (==) No monitor specified for screen "Screen-virtualbox[0]".
    Using a default monitor configuration.
[     9.178] (**) |-->Input Device "VBoxMouse"
[     9.178] (**) Option "DontZap" "on"
[     9.178] (**) Option "AllowMouseOpenFail" "on"
[     9.178] (==) Automatically adding devices
[     9.178] (==) Automatically enabling devices
[     9.178] (==) Automatically adding GPU devices
[     9.178] (**) FontPath set to:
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
[     9.178] (**) ModulePath set to "/nix/store/zanqp4p7cg9kqrwv3bj4fdsi8vjf24yk-VirtualBox-GuestAdditions-5.0.20-4.4.12/lib,/nix/store/zanqp4p7cg9kqrwv3bj4fdsi8vjf24yk-VirtualBox-GuestAdditions-5.0.20-4.4.12/lib/xorg/modules/drivers,/nix/store/zanqp4p7cg9kqrwv3bj4fdsi8vjf24yk-VirtualBox-GuestAdditions-5.0.20-4.4.12/lib/dri,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/drivers,/nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/extensions,/nix/store/xv3gqprdymjkz3xzdwa884xyh939q9hg-xf86-input-evdev-2.10.1/lib/xorg/modules/input"
[     9.178] (II) The server relies on udev to provide the list of input devices.
    If no devices become available, reconfigure udev or disable AutoAddDevices.
[     9.178] (II) Loader magic: 0x80cb80
[     9.178] (II) Module ABI versions:
[     9.178]    X.Org ANSI C Emulation: 0.4
[     9.178]    X.Org Video Driver: 19.0
[     9.178]    X.Org XInput driver : 21.0
[     9.178]    X.Org Server Extension : 9.0
[     9.180] (EE) systemd-logind: failed to get session: PID 834 does not belong to any known session
[     9.180] (II) xfree86: Adding drm device (/dev/dri/card0)
[     9.185] (--) PCI:*(0:0:2:0) 80ee:beef:0000:0000 rev 0, Mem @ 0xe0000000/134217728
[     9.185] (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
[     9.185] (II) "glx" will be loaded by default.
[     9.185] (II) LoadModule: "glx"
[     9.185] (II) Loading /nix/store/gcsmr691ah3ws4sxmcgpm85n9sy10j9g-xorg-server-1.17.4/lib/xorg/modules/extensions/libglx.so
[     9.187] (II) Module glx: vendor="X.Org Foundation"
[     9.187]    compiled for 1.17.4, module version = 1.0.0
[     9.187]    ABI class: X.Org Server Extension, version 9.0
[     9.187] (==) AIGLX enabled
[     9.187] (II) LoadModule: "vboxvideo"
[     9.187] (II) Loading /nix/store/zanqp4p7cg9kqrwv3bj4fdsi8vjf24yk-VirtualBox-GuestAdditions-5.0.20-4.4.12/lib/xorg/modules/drivers/vboxvideo_drv.so
[     9.187] (II) Module vboxvideo: vendor="Oracle Corporation"
[     9.187]    compiled for 1.17.0, module version = 1.0.1
[     9.187]    Module class: X.Org Video Driver
[     9.187]    ABI class: X.Org Video Driver, version 19.0
[     9.187] (**) Load address of symbol "VBOXVIDEO" is 0x7f5a5a8692e0
[     9.187] (II) LoadModule: "vboxmouse"
[     9.187] (WW) Warning, couldn't open module vboxmouse
[     9.187] (II) UnloadModule: "vboxmouse"
[     9.187] (II) Unloading vboxmouse
[     9.187] (EE) Failed to load module "vboxmouse" (module does not exist, 0)
[     9.187] (II) VBoxVideo: guest driver for VirtualBox: vbox
[     9.187] (++) using VT number 7

[     9.189] (II) vboxvideo: kernel driver found, not loading.
[     9.189] (EE) No devices detected.
[     9.189] (EE) 
Fatal server error:
[     9.189] (EE) no screens found(EE) 
[     9.189] (EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
[     9.189] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[     9.189] (EE) 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16641
