From: "vr2262" <vr2262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 05 May 2015 14:20:18 +0000
Message-ID: <7696.c99092627@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-99092627
X-GitHub-Login: vr2262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same errors after doing a clean install of the NixOS 15.05pre61665.4c01e6d unstable channel.

`X.0.log`:
```
[     4.098] 
X.Org X Server 1.16.4
Release Date: 2014-12-20
[     4.098] X Protocol Version 11, Revision 0
[     4.098] Build Operating System: Linux 3.14.36 x86_64 
[     4.098] Current Operating System: Linux viktor.nixos 3.18.12 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64
[     4.098] Kernel command line: BOOT_IMAGE=(hd0,msdos4)/nix/store/p7zird1zm9ldxdsgsfq41x9q1zp4svhi-linux-3.18.12/bzImage systemConfig=/nix/store/7ndc5lspx5jpk3axxhgpqkkl5dm0rjl4-nixos-15.05pre61665.4c01e6d init=/nix/store/7ndc5lspx5jpk3axxhgpqkkl5dm0rjl4-nixos-15.05pre61665.4c01e6d/init loglevel=4
[     4.098] Build Date: 24 April 2015  04:53:17AM
[     4.098]  
[     4.098] Current version of pixman: 0.32.6
[     4.098]    Before reporting problems, check http://wiki.x.org
    to make sure that you have the latest version.
[     4.098] Markers: (--) probed, (**) from config file, (==) default setting,
    (++) from command line, (!!) notice, (II) informational,
    (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[     4.099] (++) Log file: "/var/log/X.0.log", Time: Tue May  5 10:05:56 2015
[     4.099] (++) Using config file: "/nix/store/rbsdvchyp31f0mzjx49586090n112p29-xserver.conf"
[     4.099] (==) Using system config directory "/nix/store/z06j0qa4z8klvy81fy9z22fmhycinfm4-xorg-server-1.16.4/share/X11/xorg.conf.d"
[     4.099] (==) ServerLayout "Layout[all]"
[     4.099] (**) |-->Screen "Screen-nvidia[0]" (0)
[     4.099] (**) |   |-->Monitor "<default monitor>"
[     4.099] (**) |   |-->Device "Device-nvidia[0]"
[     4.099] (==) No monitor specified for screen "Screen-nvidia[0]".
    Using a default monitor configuration.
[     4.099] (**) Option "AllowMouseOpenFail" "on"
[     4.099] (==) Automatically adding devices
[     4.099] (==) Automatically enabling devices
[     4.099] (==) Automatically adding GPU devices
[     4.099] (**) FontPath set to:
    /nix/store/lr2mapbgchdlrldlcgzmjnnrnwq7ijrp-font-bh-ttf-1.0.3/lib/X11/fonts/TTF,
    /nix/store/r4adxjkwq3g8gq06yl5w9jcc06m0z5sw-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/9vxdbarq2dx0b6mzfkwp5lwd01dgvv7z-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
    /nix/store/if66sslh4yywfr3gph8d1nq7gqjbhpzd-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/k3as755n0aq58dby56banjb6971bqnkw-font-misc-misc-1.1.2/lib/X11/fonts/misc,
    /nix/store/fm1v7ia144vcg6pqxh02v1qnv37lpbc7-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
    /nix/store/dp51hcr529psw3bv2x7rypbx6fp6pxi3-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
    /nix/store/cn6r677pjf5plcvr2igfq53vnwkbn8v6-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
[     4.099] (**) ModulePath set to "/nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib,/nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/tls,/nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/xorg/modules,/nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/xorg/modules/extensions,/nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/xorg/modules/drivers,/nix/store/z06j0qa4z8klvy81fy9z22fmhycinfm4-xorg-server-1.16.4/lib/xorg/modules,/nix/store/z06j0qa4z8klvy81fy9z22fmhycinfm4-xorg-server-1.16.4/lib/xorg/modules/extensions,/nix/store/z06j0qa4z8klvy81fy9z22fmhycinfm4-xorg-server-1.16.4/lib/xorg/modules/multimedia,/nix/store/3d2fh17r0v8b773m8wlrhmx3wyg6vyyp-xf86-input-evdev-2.9.1/lib/xorg/modules/input,/nix/store/gkpqh1sqfizbf3v230df2xnkgissvij9-xf86-input-synaptics-1.8.1/lib/xorg/modules/input"
[     4.099] (II) The server relies on udev to provide the list of input devices.
    If no devices become available, reconfigure udev or disable AutoAddDevices.
[     4.099] (II) Loader magic: 0x80d960
[     4.099] (II) Module ABI versions:
[     4.099]    X.Org ANSI C Emulation: 0.4
[     4.099]    X.Org Video Driver: 18.0
[     4.099]    X.Org XInput driver : 21.0
[     4.099]    X.Org Server Extension : 8.0
[     4.099] (EE) systemd-logind: failed to get session: PID 817 does not belong to any known session
[     4.100] (II) xfree86: Adding drm device (/dev/dri/card0)
[     4.100] (II) xfree86: Adding drm device (/dev/dri/card1)
[     4.100] (--) PCI:*(0:0:2:0) 8086:0416:1558:2300 rev 6, Mem @ 0xf7400000/4194304, 0xd0000000/268435456, I/O @ 0x0000f000/64
[     4.100] (--) PCI: (0:1:0:0) 10de:1392:1558:2300 rev 162, Mem @ 0xf6000000/16777216, 0xe0000000/268435456, 0xf0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
[     4.101] (II) Open ACPI successful (/var/run/acpid.socket)
[     4.101] (II) "glx" will be loaded by default.
[     4.101] (II) LoadModule: "glx"
[     4.101] (II) Loading /nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/xorg/modules/extensions/libglx.so
[     4.107] (II) Module glx: vendor="NVIDIA Corporation"
[     4.107]    compiled for 4.0.2, module version = 1.0.0
[     4.107]    Module class: X.Org Server Extension
[     4.107] (II) NVIDIA GLX Module  346.59  Tue Mar 31 13:38:58 PDT 2015
[     4.107] (II) LoadModule: "nvidia"
[     4.107] (II) Loading /nix/store/0smrdfnk2dvz1qmhbgdya8yff4izfhcn-nvidia-x11-346.59-3.18.12/lib/xorg/modules/drivers/nvidia_drv.so
[     4.107] (II) Module nvidia: vendor="NVIDIA Corporation"
[     4.107]    compiled for 4.0.2, module version = 1.0.0
[     4.107]    Module class: X.Org Video Driver
[     4.107] (II) NVIDIA dlloader X Driver  346.59  Tue Mar 31 13:17:41 PDT 2015
[     4.107] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[     4.107] (++) using VT number 7

[     4.111] (EE) No devices detected.
[     4.111] (EE) 
Fatal server error:
[     4.111] (EE) no screens found(EE) 
[     4.111] (EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
[     4.111] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[     4.111] (EE) 
```
`dmesg | grep -i nvidia`:
``` console
[    1.240985] nvidia: module license 'NVIDIA' taints kernel.
[    1.246329] [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor 0
[    1.246332] NVRM: loading NVIDIA UNIX x86_64 Kernel Module  346.59  Tue Mar 31 14:10:31 PDT 2015
[    1.250605] nvidia_uvm: Loaded the UVM driver, major device number 251
```
