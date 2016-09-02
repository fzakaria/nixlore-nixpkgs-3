From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Fri, 02 Sep 2016 18:43:29 +0000
Message-ID: <16779.c244456636@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-244456636
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat
Good catch! The xfce4-terminal was indeed in my user environment.

And it turns out, after running a:
`nix-env -i xfce4-terminal -f /home/ptival/nixpkgs`
xfce4-terminal started working again! (where nixpkgs was checked out at 6b20d5b)

Indeed the issue seemed to be that I had a different install of xfce4-terminal.

For the record:

`configuration.nix`: https://github.com/Ptival/config/blob/master/configuration.nix

As for my video drivers, I'm not sure, something Virtualbox-related, see here:
```
-- Logs begin at Tue 2016-08-02 11:25:34 PDT, end at Sun 2016-09-04 10:26:20 PDT. --
Sep 05 11:34:32 onyx systemd[1]: Starting X11 Server...
Sep 05 11:34:32 onyx systemd[1]: Started X11 Server.
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'xfce' - xfce
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'none + xmonad' - none + xmonad
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'xfce + xmonad' - xfce + xmonad
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'xfce' - xfce
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'none + xmonad' - none + xmonad
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/r2rw1zyiqlfpk7g0n092s9w07zmp959c-xsession 'xfce + xmonad' - xfce + xmonad
Sep 05 11:34:32 onyx display-manager[552]: /nix/store/qd3mcm6x4jj66jx10ni8g0fr92983dm8-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Sep 05 11:34:32 onyx display-manager[552]: X.Org X Server 1.18.3
Sep 05 11:34:32 onyx display-manager[552]: Release Date: 2016-04-04
Sep 05 11:34:32 onyx display-manager[552]: X Protocol Version 11, Revision 0
Sep 05 11:34:32 onyx display-manager[552]: Build Operating System: Linux 4.4.14 x86_64
Sep 05 11:34:32 onyx display-manager[552]: Current Operating System: Linux onyx 4.4.19 #1-NixOS SMP Sat Aug 20 16:09:38 UTC 2016 x86_64
Sep 05 11:34:32 onyx display-manager[552]: Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/q08yfi1604bbyl17q0iccy2mzb1q3854-linux-4.4.19/bzImage systemConfig=/nix/store/pq26cz5v2fqlk5kqz0nxldvdfx8bqr9q-nixos-system-onyx-16.09.git.6b20d5b init=/nix/store/pq26cz5v2fqlk5kqz0nxldvdfx8bqr9q-nixos-system-onyx-16.09.git.6b20d5b/init loglevel=4
Sep 05 11:34:32 onyx display-manager[552]: Build Date: 28 August 2016  12:16:05AM
Sep 05 11:34:32 onyx display-manager[552]:  
Sep 05 11:34:32 onyx display-manager[552]: Current version of pixman: 0.34.0
Sep 05 11:34:32 onyx display-manager[552]:         Before reporting problems, check http://wiki.x.org
Sep 05 11:34:32 onyx display-manager[552]:         to make sure that you have the latest version.
Sep 05 11:34:32 onyx display-manager[552]: Markers: (--) probed, (**) from config file, (==) default setting,
Sep 05 11:34:32 onyx display-manager[552]:         (++) from command line, (!!) notice, (II) informational,
Sep 05 11:34:32 onyx display-manager[552]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 05 11:34:32 onyx display-manager[552]: (++) Log file: "/dev/null", Time: Mon Sep  5 11:34:32 2016
Sep 05 11:34:32 onyx display-manager[552]: (++) Using config file: "/nix/store/z9gnhhzwgzvqnjmzlzra3rm13m96sbqf-xserver.conf"
Sep 05 11:34:32 onyx display-manager[552]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Sep 05 11:34:32 onyx display-manager[552]: (==) Using system config directory "/nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/share/X11/xorg.conf.d"
Sep 05 11:34:32 onyx display-manager[552]: (==) ServerLayout "Layout[all]"
Sep 05 11:34:32 onyx display-manager[552]: (**) |-->Screen "Screen-virtualbox[0]" (0)
Sep 05 11:34:32 onyx display-manager[552]: (**) |   |-->Monitor "<default monitor>"
Sep 05 11:34:32 onyx display-manager[552]: (**) |   |-->Device "Device-virtualbox[0]"
Sep 05 11:34:32 onyx display-manager[552]: (==) No monitor specified for screen "Screen-virtualbox[0]".
Sep 05 11:34:32 onyx display-manager[552]:         Using a default monitor configuration.
Sep 05 11:34:32 onyx display-manager[552]: (**) |-->Screen "Screen-modesetting[0]" (1)
Sep 05 11:34:32 onyx display-manager[552]: (**) |   |-->Monitor "<default monitor>"
Sep 05 11:34:32 onyx display-manager[552]: (**) |   |-->Device "Device-modesetting[0]"
Sep 05 11:34:32 onyx display-manager[552]: (==) No monitor specified for screen "Screen-modesetting[0]".
Sep 05 11:34:32 onyx display-manager[552]:         Using a default monitor configuration.
Sep 05 11:34:32 onyx display-manager[552]: (**) |-->Input Device "VBoxMouse"
Sep 05 11:34:32 onyx display-manager[552]: (**) Option "DontZap" "on"
Sep 05 11:34:32 onyx display-manager[552]: (**) Option "AllowMouseOpenFail" "on"
Sep 05 11:34:32 onyx display-manager[552]: (==) Automatically adding devices
Sep 05 11:34:32 onyx display-manager[552]: (==) Automatically enabling devices
Sep 05 11:34:32 onyx display-manager[552]: (==) Automatically adding GPU devices
Sep 05 11:34:32 onyx display-manager[552]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Sep 05 11:34:32 onyx display-manager[552]: (**) FontPath set to:
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/bg9lxschbjrnmg00hkip83znipq5bw5k-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/2rn7g4s45ypp7n1if378n4yyb5a5cg02-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/xgajx7a1snhc0yd9p5d86hm17n81ppcb-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/p34jd8a6kc6wgr3ivpggh27ndqa0fyx8-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/4i5aid02p1kw886mirgfghlq8kaimnjv-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/038asiair119icss9hnxjl11vhfybbpr-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/gqvv9ffp20hkwvqg820y84bfims35a86-unifont-9.0.01/share/fonts,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/w074lhslg8ng6sgfasfb0bws33bfr0w8-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Sep 05 11:34:32 onyx display-manager[552]:         /nix/store/grxq6j9vaz2bqx44zkyx33x6x67lq0y5-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Sep 05 11:34:32 onyx display-manager[552]: (**) ModulePath set to "/nix/store/dzqpi4kgzjwhn3gn2fmal8haqvgdipgr-VirtualBox-GuestAdditions-5.0.26-4.4.19/lib,/nix/store/dzqpi4kgzjwhn3gn2fmal8haqvgdipgr-VirtualBox-GuestAdditions-5.0.26-4.4.19/lib/dri,/nix/store/dzqpi4kgzjwhn3gn2fmal8haqvgdipgr-VirtualBox-GuestAdditions-5.0.26-4.4.19/lib/xorg/modules/drivers,/nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/lib/xorg/modules,/nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/lib/xorg/modules/drivers,/nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/lib/xorg/modules/extensions,/nix/store/6iyqnds5ywhabyp1s409b16cj082rgll-xf86-input-evdev-2.10.2/lib/xorg/modules/input"
Sep 05 11:34:32 onyx display-manager[552]: (II) The server relies on udev to provide the list of input devices.
Sep 05 11:34:32 onyx display-manager[552]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Sep 05 11:34:32 onyx display-manager[552]: (II) Loader magic: 0x819d00
Sep 05 11:34:32 onyx display-manager[552]: (II) Module ABI versions:
Sep 05 11:34:32 onyx display-manager[552]:         X.Org ANSI C Emulation: 0.4
Sep 05 11:34:32 onyx display-manager[552]:         X.Org Video Driver: 20.0
Sep 05 11:34:32 onyx display-manager[552]:         X.Org XInput driver : 22.1
Sep 05 11:34:32 onyx display-manager[552]:         X.Org Server Extension : 9.0
Sep 05 11:34:32 onyx display-manager[552]: (++) using VT number 7
Sep 05 11:34:32 onyx display-manager[552]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Sep 05 11:34:32 onyx display-manager[552]: (--) PCI:*(0:0:2:0) 80ee:beef:0000:0000 rev 0, Mem @ 0xe0000000/134217728
Sep 05 11:34:32 onyx display-manager[552]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Sep 05 11:34:32 onyx display-manager[552]: (II) "glx" will be loaded by default.
Sep 05 11:34:32 onyx display-manager[552]: (II) LoadModule: "glx"
Sep 02 11:33:19 onyx display-manager[552]: (II) Loading /nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/lib/xorg/modules/extensions/libglx.so
Sep 02 11:33:19 onyx display-manager[552]: (II) Module glx: vendor="X.Org Foundation"
Sep 02 11:33:19 onyx display-manager[552]:         compiled for 1.18.3, module version = 1.0.0
Sep 02 11:33:19 onyx display-manager[552]:         ABI class: X.Org Server Extension, version 9.0
Sep 02 11:33:19 onyx display-manager[552]: (==) AIGLX enabled
Sep 02 11:33:19 onyx display-manager[552]: (II) LoadModule: "vboxvideo"
Sep 02 11:33:19 onyx display-manager[552]: (II) Loading /nix/store/dzqpi4kgzjwhn3gn2fmal8haqvgdipgr-VirtualBox-GuestAdditions-5.0.26-4.4.19/lib/xorg/modules/drivers/vboxvideo_drv.so
Sep 02 11:33:19 onyx display-manager[552]: (II) Module vboxvideo: vendor="Oracle Corporation"
Sep 02 11:33:19 onyx display-manager[552]:         compiled for 1.18.0, module version = 1.0.1
Sep 02 11:33:19 onyx display-manager[552]:         Module class: X.Org Video Driver
Sep 02 11:33:19 onyx display-manager[552]:         ABI class: X.Org Video Driver, version 20.0
Sep 02 11:33:19 onyx display-manager[552]: (**) Load address of symbol "VBOXVIDEO" is 0x7ffba7e812e0
Sep 02 11:33:19 onyx display-manager[552]: (II) LoadModule: "modesetting"
Sep 02 11:33:19 onyx display-manager[552]: (II) Loading /nix/store/sxksyfzh5nqd03gvj9i79ibj1wfaf9zy-xorg-server-1.18.3/lib/xorg/modules/drivers/modesetting_drv.so
Sep 02 11:33:19 onyx display-manager[552]: (II) Module modesetting: vendor="X.Org Foundation"
Sep 02 11:33:19 onyx display-manager[552]:         compiled for 1.18.3, module version = 1.18.3
Sep 02 11:33:19 onyx display-manager[552]:         Module class: X.Org Video Driver
Sep 02 11:33:19 onyx display-manager[552]:         ABI class: X.Org Video Driver, version 20.0
Sep 02 11:33:19 onyx display-manager[552]: (II) LoadModule: "vboxmouse"
Sep 02 11:33:19 onyx display-manager[552]: (WW) Warning, couldn't open module vboxmouse
Sep 02 11:33:19 onyx display-manager[552]: (II) UnloadModule: "vboxmouse"
Sep 02 11:33:19 onyx display-manager[552]: (II) Unloading vboxmouse
Sep 02 11:33:19 onyx display-manager[552]: (EE) Failed to load module "vboxmouse" (module does not exist, 0)
Sep 02 11:33:19 onyx display-manager[552]: (II) VBoxVideo: guest driver for VirtualBox: vbox
Sep 02 11:33:19 onyx display-manager[552]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
Sep 02 11:33:20 onyx display-manager[552]: (WW) Falling back to old probe method for modesetting
Sep 02 11:33:20 onyx display-manager[552]: (EE) open /dev/dri/card0: No such file or directory
Sep 02 11:33:20 onyx display-manager[552]: (II) VBoxVideo(0): VirtualBox guest additions video driver version 5.0.26r108824
Sep 02 11:33:20 onyx display-manager[552]: (II) Loading sub module "ramdac"
Sep 02 11:33:20 onyx display-manager[552]: (II) LoadModule: "ramdac"
Sep 02 11:33:20 onyx display-manager[552]: (II) Module "ramdac" already built-in
Sep 02 11:33:20 onyx display-manager[552]: (II) Loading sub module "fb"
Sep 02 11:33:20 onyx display-manager[552]: (II) LoadModule: "fb"
Sep 02 11:33:23 onyx systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
Sep 02 11:33:23 onyx systemd[1]: Stopped X11 Server.
Sep 02 11:33:23 onyx systemd[1]: Starting X11 Server...
Sep 02 11:33:23 onyx systemd[1]: Started X11 Server.
```
