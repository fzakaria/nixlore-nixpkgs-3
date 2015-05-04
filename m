From: "vr2262" <vr2262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Mon, 04 May 2015 16:25:32 +0000
Message-ID: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696
X-GitHub-Login: vr2262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the NixOS manual, I tried to enable the Nvidia driver using
```
services.xserver.videoDrivers = [ "nvidia" ];
```
After rebuilding and rebooting, X doesn't start. I tried to check the display manager service:
``` console
$ systemctl status display-manager
● display-manager.service - X11 Server
   Loaded: loaded (/nix/store/zacnf54ph45ghlgg5axiqizrc827q390-unit-display-manager.service/display-manager.service)
   Active: active (running) since Mon 2015-05-04 18:10:48 CEST; 1min 1s ago
  Process: 1626 ExecStartPre=/nix/store/m0nmfbpwcb5zf3r7qbmpjc486r43ksnn-unit-script/bin/display-manager-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1640 (gdm)
   CGroup: /system.slice/display-manager.service
           └─1640 /nix/store/1nnnvi056hkkiffz49yplgl5g2dyic1g-gdm-3.12.2/sbin/gdm

May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: (EE)
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: Please consult the The X.Org Foundation support
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: at http://wiki.x.org
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: for help.
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: (EE)
May 04 18:10:48 viktor.zareason.nixos gdm-Xorg-:5[1694]: (EE) Server terminated with error (1). Closing log file.
May 04 18:10:48 viktor.zareason.nixos display-manager-start[1640]: Child process 1694 was already dead.
May 04 18:10:48 viktor.zareason.nixos display-manager-start[1640]: GdmDisplay: display lasted 0.042872 seconds
May 04 18:10:48 viktor.zareason.nixos display-manager-start[1640]: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
```
X.0.log:
```
[     5.011] 
X.Org X Server 1.16.4
Release Date: 2014-12-20
[     5.011] X Protocol Version 11, Revision 0
[     5.011] Build Operating System: Linux 3.12.27 x86_64 
[     5.011] Current Operating System: Linux viktor.zareason.nixos 3.14.34 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64
[     5.011] Kernel command line: BOOT_IMAGE=(hd0,msdos4)/nix/store/2g0dz7iapq7fynpngqyr33pj09bkq9zk-linux-3.14.34/bzImage systemConfig=/nix/store/ikr7al2havs36hla1n0v7qg7sdn5g1n4-nixos-14.12.496.5f7d374 init=/nix/store/ikr7al2havs36hla1n0v7qg7sdn5g1n4-nixos-14.12.496.5f7d374/init loglevel=4
[     5.011] Build Date: 01 March 2015  04:27:12AM
[     5.011]  
[     5.011] Current version of pixman: 0.32.6
[     5.011]    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
[     5.011] Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[     5.011] (++) Log file: "/var/log/X.0.log", Time: Mon May  4 18:10:48 2015
[     5.012] (++) Using config file: "/nix/store/23p9nmyqay94895yyxq121v9287kvmzd-xserver.conf"
[     5.012] (==) Using system config directory "/nix/store/byfwj18c0vqv7z23grqjb4zdjkcdfwp5-xorg-server-1.16.4/share/X11/xorg.conf.d"
[     5.012] (==) ServerLayout "Layout[all]"
[     5.012] (**) |-->Screen "Screen-nvidia[0]" (0)
[     5.012] (**) |   |-->Monitor "<default monitor>"
[     5.012] (**) |   |-->Device "Device-nvidia[0]"
[     5.012] (==) No monitor specified for screen "Screen-nvidia[0]".
    Using a default monitor configuration.
[     5.012] (**) Option "AllowMouseOpenFail" "on"
[     5.012] (==) Automatically adding devices
[     5.012] (==) Automatically enabling devices
[     5.012] (==) Automatically adding GPU devices
[     5.012] (**) FontPath set to:
    /nix/store/3pbnv5fsknh53cfjwqb89n0s75ywmkny-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
    /nix/store/id3pjhddh4iy42yml928f54wr585s8mn-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/iycwkhsz5im0wjq9kb54yxig0049frm1-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
    /nix/store/l8rcr4dnps5c4rjsdbsbn9a5znlw0hd9-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/nwxwvz3z4qxb6ljaxrcbnphkxdl3cjh4-font-misc-misc-1.1.2/lib/X11/fonts/misc,
    /nix/store/9qfd5x9pbbjgnmrqwrhcwkjxw8b9k9ym-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
    /nix/store/bq4i16p6jhzcm4i1pqarwzyjlxv9ma4v-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/rrnyihgrhwjxnasp6jaira12rmarwd7r-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[     5.012] (**) ModulePath set to "/nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib,/nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/xorg/modules,/nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/xorg/modules/drivers,/nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/xorg/modules/extensions,/nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/tls,/nix/store/byfwj18c0vqv7z23grqjb4zdjkcdfwp5-xorg-server-1.16.4/lib/xorg/modules,/nix/store/byfwj18c0vqv7z23grqjb4zdjkcdfwp5-xorg-server-1.16.4/lib/xorg/modules/extensions,/nix/store/byfwj18c0vqv7z23grqjb4zdjkcdfwp5-xorg-server-1.16.4/lib/xorg/modules/multimedia,/nix/store/g1awh0crnm8770ydfp17g22vpr26n4v4-xf86-input-evdev-2.9.1/lib/xorg/modules/input,/nix/store/hlw13bfcq7czs7h23m9ykkw87rypimb1-xf86-input-synaptics-1.8.1/lib/xorg/modules/input"
[     5.012] (II) The server relies on udev to provide the list of input devices.
    If no devices become available, reconfigure udev or disable AutoAddDevices.
[     5.012] (II) Loader magic: 0x80d9c0
[     5.012] (II) Module ABI versions:
[     5.012]    X.Org ANSI C Emulation: 0.4
[     5.012]    X.Org Video Driver: 18.0
[     5.012]    X.Org XInput driver : 21.0
[     5.012]    X.Org Server Extension : 8.0
[     5.013] (EE) systemd-logind: failed to get session: PID 1694 does not belong to any known session
[     5.013] (II) xfree86: Adding drm device (/dev/dri/card1)
[     5.013] (II) xfree86: Adding drm device (/dev/dri/card0)
[     5.014] (--) PCI:*(0:0:2:0) 8086:0416:1558:2300 rev 6, Mem @ 0xf7400000/4194304, 0xd0000000/268435456, I/O @ 0x0000f000/64
[     5.014] (--) PCI: (0:1:0:0) 10de:1392:1558:2300 rev 162, Mem @ 0xf6000000/16777216, 0xe0000000/268435456, 0xf0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
[     5.014] (II) Open ACPI successful (/var/run/acpid.socket)
[     5.014] (II) "glx" will be loaded by default.
[     5.014] (II) LoadModule: "glx"
[     5.014] (II) Loading /nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/xorg/modules/extensions/libglx.so
[     5.022] (II) Module glx: vendor="NVIDIA Corporation"
[     5.022]    compiled for 4.0.2, module version = 1.0.0
[     5.022]    Module class: X.Org Server Extension
[     5.022] (II) NVIDIA GLX Module  340.65  Tue Dec  2 09:10:06 PST 2014
[     5.022] (II) LoadModule: "nvidia"
[     5.023] (II) Loading /nix/store/3536xcs59rhrdkj6h286y9pxngv1xnf2-nvidia-x11-340.65-3.14.34/lib/xorg/modules/drivers/nvidia_drv.so
[     5.023] (II) Module nvidia: vendor="NVIDIA Corporation"
[     5.023]    compiled for 4.0.2, module version = 1.0.0
[     5.023]    Module class: X.Org Video Driver
[     5.023] (II) NVIDIA dlloader X Driver  340.65  Tue Dec  2 08:47:36 PST 2014
[     5.023] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[     5.023] (++) using VT number 7

[     5.028] (EE) No devices detected.
[     5.028] (EE) 
Fatal server error:
[     5.028] (EE) no screens found(EE) 
[     5.028] (EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
[     5.028] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[     5.028] (EE) 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7696
