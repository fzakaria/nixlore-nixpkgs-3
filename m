From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee is broken
Date: Wed, 04 May 2016 22:16:04 +0000
Message-ID: <15234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15234
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After recent upgrade on unstable. `primusrun` failed to run any program with error:
```
primus: fatal: Bumblebee daemon reported: error: [XORG] (EE) systemd-logind: failed to get session: PID 1901 does not belong to any known session
```
Below is the full content of `X.bumblebee.log`:
```
[ 46832.144] 
X.Org X Server 1.17.4
Release Date: 2015-10-28
[ 46832.144] X Protocol Version 11, Revision 0
[ 46832.144] Build Operating System: Linux 3.14.58 x86_64 
[ 46832.144] Current Operating System: Linux nicethoughts 4.4.7 #1-NixOS SMP Tue Apr 12 16:09:26 UTC 2016 x86_64
[ 46832.144] Kernel command line: initrd=\efi\nixos\lylmqkvsxnqmvk1gdbxgqdhgf3rw3sg8-initrd-initrd.efi systemConfig=/nix/store/q4fck0ymw3sch74rjzmzkkjmbl2fgw2a-nixos-system-nicethoughts-16.09pre82105.7465bcd init=/nix/store/q4fck0ymw3sch74rjzmzkkjmbl2fgw2a-nixos-system-nicethoughts-16.09pre82105.7465bcd/init loglevel=4 i915.modeset=1 i8042.reset=1 acpi_sleep=nonvs
[ 46832.144] Build Date: 24 April 2016  06:21:27PM
[ 46832.144]  
[ 46832.144] Current version of pixman: 0.34.0
[ 46832.144]    Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
[ 46832.144] Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[ 46832.144] (++) Log file: "/var/log/X.bumblebee.log", Time: Thu May  5 22:15:54 2016
[ 46832.161] (++) Using config file: "/nix/store/fsaa93imaalyrw5p3d488dcp3g2d41kn-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nvidia"
[ 46832.161] (++) Using config directory: "/nix/store/fsaa93imaalyrw5p3d488dcp3g2d41kn-bumblebee-3.2.1/etc/bumblebee/xorg.conf.d"
[ 46832.161] (==) Using system config directory "/nix/store/mf9jy5b5add75wzpnxrsqb2hmx6jn5zq-xorg-server-1.17.4/share/X11/xorg.conf.d"
[ 46832.212] (==) ServerLayout "Layout0"
[ 46832.212] (==) No screen section available. Using defaults.
[ 46832.212] (**) |-->Screen "Default Screen Section" (0)
[ 46832.212] (**) |   |-->Monitor "<default monitor>"
[ 46832.212] (==) No device specified for screen "Default Screen Section".
        Using the first device section listed.
[ 46832.212] (**) |   |-->Device "DiscreteNvidia"
[ 46832.212] (==) No monitor specified for screen "Default Screen Section".
        Using a default monitor configuration.
[ 46832.212] (**) Option "AutoAddDevices" "false"
[ 46832.212] (**) Option "AutoAddGPU" "false"
[ 46832.212] (**) Not automatically adding devices
[ 46832.212] (==) Automatically enabling devices
[ 46832.212] (**) Not automatically adding GPU devices
[ 46832.230] (==) FontPath set to:

[ 46832.230] (++) ModulePath set to "/nix/store/sx4skr7hjs76kcgcfl04mlxs4ccskgv6-nvidia-x11-361.42-4.4.7/lib/xorg/modules,/nix/store/f1nc16ndn0bignwcvlcq4c8fr08rzng2-xorg-server-1.17.4-dev/lib/xorg/modules"
[ 46832.230] (==) |-->Input Device "<default pointer>"
[ 46832.230] (==) |-->Input Device "<default keyboard>"
[ 46832.230] (==) The core pointer device wasn't specified explicitly in the layout.
        Using the default mouse configuration.
[ 46832.230] (==) The core keyboard device wasn't specified explicitly in the layout.
        Using the default keyboard configuration.
[ 46832.230] (II) Loader magic: 0x80bb60
[ 46832.230] (II) Module ABI versions:
[ 46832.230]    X.Org ANSI C Emulation: 0.4
[ 46832.230]    X.Org Video Driver: 19.0
[ 46832.230]    X.Org XInput driver : 21.0
[ 46832.230]    X.Org Server Extension : 9.0
[ 46832.246] (EE) systemd-logind: failed to get session: PID 8505 does not belong to any known session
[ 46832.246] (II) xfree86: Adding drm device (/dev/dri/card1)
[ 46832.246] (II) xfree86: Adding drm device (/dev/dri/card0)
[ 46832.247] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied
[ 46832.248] (--) PCI:*(0:1:0:0) 10de:139b:1028:06e4 rev 162, Mem @ 0xdc000000/16777216, 0xb0000000/268435456, 0xc0000000/33554432, I/O @ 0x0000e000/128, BIOS @ 0x????????/524288
[ 46832.248] (II) Open ACPI successful (/var/run/acpid.socket)
[ 46832.248] (II) LoadModule: "glx"
[ 46832.260] (II) Loading /nix/store/sx4skr7hjs76kcgcfl04mlxs4ccskgv6-nvidia-x11-361.42-4.4.7/lib/xorg/modules/extensions/libglx.so
[ 46833.416] (II) Module glx: vendor="NVIDIA Corporation"
[ 46833.416]    compiled for 4.0.2, module version = 1.0.0
[ 46833.416]    Module class: X.Org Server Extension
[ 46833.451] (II) NVIDIA GLX Module  361.42  Tue Mar 22 17:25:45 PDT 2016
[ 46833.484] (II) LoadModule: "nvidia"
[ 46833.484] (II) Loading /nix/store/sx4skr7hjs76kcgcfl04mlxs4ccskgv6-nvidia-x11-361.42-4.4.7/lib/xorg/modules/drivers/nvidia_drv.so
[ 46833.631] (II) Module nvidia: vendor="NVIDIA Corporation"
[ 46833.631]    compiled for 4.0.2, module version = 1.0.0
[ 46833.631]    Module class: X.Org Video Driver
[ 46833.644] (II) LoadModule: "mouse"
[ 46833.680] (WW) Warning, couldn't open module mouse
[ 46833.680] (II) UnloadModule: "mouse"
[ 46833.680] (II) Unloading mouse
[ 46833.680] (EE) Failed to load module "mouse" (module does not exist, 0)
[ 46833.680] (II) LoadModule: "kbd"
[ 46833.680] (WW) Warning, couldn't open module kbd
[ 46833.680] (II) UnloadModule: "kbd"
[ 46833.680] (II) Unloading kbd
[ 46833.680] (EE) Failed to load module "kbd" (module does not exist, 0)
[ 46833.680] (II) NVIDIA dlloader X Driver  361.42  Tue Mar 22 17:04:20 PDT 2016
[ 46833.680] (II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
[ 46833.696] (--) using VT number 7

[ 46833.711] (II) Loading sub module "fb"
[ 46833.711] (II) LoadModule: "fb"
[ 46833.711] (WW) Warning, couldn't open module fb
[ 46833.711] (II) UnloadModule: "fb"
[ 46833.711] (II) Unloading fb
[ 46833.711] (EE) Failed to load module "fb" (module does not exist, 0)
[ 46833.711] (EE) NVIDIA: Failed to load the fb module.
[ 46833.711] (EE) No devices detected.
[ 46833.711] (EE) 
Fatal server error:
[ 46833.711] (EE) no screens found(EE) 
[ 46833.711] (EE) 
Please consult the The X.Org Foundation support 
         at http://wiki.x.org
 for help. 
[ 46833.711] (EE) Please also check the log file at "/var/log/X.bumblebee.log" for additional information.
[ 46833.711] (EE)
```
### Steps to reproduce

Set `hardware.bumblebee.enable = true;` and run `primusrun glxgears` results in the above error.
## Technical details
- System: NixOS 16.09pre82105.7465bcd (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre82105.7465bcd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15234
