From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVidia driver does not work on Dell Precision 5530 laptop
Date: Mon, 16 Sep 2019 17:35:08 +0000
Message-ID: <68929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68929
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot use the NVidia graphics card that's built into my Dell laptop. I have tried all conceivable methods of enabling it, but none worked.

Any attempt to let Xorg use the `nvidia` driver fails to recognize a valid screen. (I'll attach a complete log below.) Bumblebee cannot enable the graphics card, apparently because the NVidia firmware does not support enabling it once it has been disabled? I've google'd a bit for explanations and ran into https://github.com/Witko/nvidia-xrun, which appears to be a newer replacement for Bumblebee?

Anyhow, any suggestions how to fix that mess would be appreciated.

~~~
X.Org X Server 1.20.5
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.9.75-rc1 x86_64
Current Operating System: Linux monstertop 5.2.13 #1-NixOS SMP Fri Sep 6 10:42:01 UTC 2019 x86_64
Kernel command line: BOOT_IMAGE=(hd1,gpt1)//kernels/nlmzk29qvwdwqip753w9wis4sk86d5xc-linux-5.2.13-bzImage systemConfig=/nix/store/f88xhw57bgzmqdw5h0llqqvkwmpm9rzp-nixos-system-monstertop-19.09pre192418.e19054ab3cd init=/nix/store/f88xhw57bgzmqdw5h0llqqvkwmpm9rzp-nixos-system-monstertop-19.09pre192418.e19054ab3cd/init printk.time=0 clocksource=acpi_pm tsc=unstable loglevel=4 nvidia-drm.modeset=1
Build Date: 30 May 2019  06:28:09PM

Current version of pixman: 0.38.4
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/dev/null", Time: Mon Sep 16 17:41:17 2019
(++) Using config file: "/nix/store/aqj17qbhvbl084q1xcww00cx531p3l2m-xserver.conf"
(==) Using config directory: "/etc/X11/xorg.conf.d"
(==) Using system config directory "/nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/share/X11/xorg.conf.d"
(==) ServerLayout "Layout[all]"
(**) |-->Screen "Screen-nvidia[0]" (0)
(**) |   |-->Monitor "<default monitor>"
(**) |   |-->Device "Device-nvidia[0]"
(**) |   |-->GPUDevice "nvidia-optimus-intel"
(==) No monitor specified for screen "Screen-nvidia[0]".
        Using a default monitor configuration.
(**) |-->Inactive Device "nvidia-optimus-intel"
(**) Option "DontZap" "on"
(**) Option "AllowMouseOpenFail" "on"
(==) Automatically adding devices
(==) Automatically enabling devices
(==) Automatically adding GPU devices
(==) Max clients allowed: 256, resource mask: 0x1fffff
(**) FontPath set to:
        /nix/store/wlydlm3cjcdilkhg8096a9yss6s0hnim-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
        /nix/store/ci7qsvwr24f4s2i3y7izs5cf81zs2x6c-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
        /nix/store/77xn5z1n7yw5awf9a7byyhk0iylz6lyf-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
        /nix/store/hixg6sm6gpb005q28kwy5qla70p5g9b4-font-misc-misc-1.1.2/lib/X11/fonts/misc,
        /nix/store/4vq9ny2pf7bzbdixyyiqkwdjnhcnbhgv-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
        /nix/store/nyx1r5a0vnw0s84p8nh1mqcln89rm3rl-unifont-12.1.03/share/fonts,
        /nix/store/8slxc0drcjlxcsakbq09l9yfnmni4iv7-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
        /nix/store/pci9kdzqf7316w5lqdim08lk3067b4in-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
(**) ModulePath set to "/nix/store/qypkrykd93y4810kbygy9mmsxmzm1hif-nvidia-x11-435.21-5.2.13-bin/lib/xorg/modules/drivers,/nix/store/qypkrykd93y4810kbygy9mmsxmzm1hif-nvidia-x11-435.21-5.2.13-bin/lib/xorg/modules/extensions,/nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules,/nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/drivers,/nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/extensions,/nix/store/f2g930p9b4sx08h3w2kd7q79j6kvjxjp-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/hriba7mp7bp8kx13n2hm8lp4dycmibbr-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
(II) The server relies on udev to provide the list of input devices.
        If no devices become available, reconfigure udev or disable AutoAddDevices.
(II) Loader magic: 0x623d40
(II) Module ABI versions:
        X.Org ANSI C Emulation: 0.4
        X.Org Video Driver: 24.0
        X.Org XInput driver : 24.1
        X.Org Server Extension : 10.0
(++) using VT number 7
(II) systemd-logind: took control of session /org/freedesktop/login1/session/c2
(II) xfree86: Adding drm device (/dev/dri/card0)
(II) systemd-logind: got fd for /dev/dri/card0 226:0 fd 14 paused 0
(II) xfree86: Adding drm device (/dev/dri/card1)
(II) systemd-logind: got fd for /dev/dri/card1 226:1 fd 15 paused 0
(--) PCI:*(0@0:2:0) 8086:3e9b:1028:087d rev 0, Mem @ 0xeb000000/16777216, 0x80000000/268435456, I/O @ 0x00004000/64, BIOS @ 0x????????/131072
(--) PCI: (1@0:0:0) 10de:1cbb:1028:087d rev 161, Mem @ 0xec000000/16777216, 0xc0000000/268435456, 0xd0000000/33554432, I/O @ 0x00003000/128, BIOS @ 0x????????/524288
(II) Open ACPI successful (/var/run/acpid.socket)
(II) "glx" will be loaded by default.
(II) LoadModule: "glx"
(II) Loading /nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/extensions/libglx.so
(II) Module glx: vendor="X.Org Foundation"
        compiled for 1.20.5, module version = 1.0.0
        ABI class: X.Org Server Extension, version 10.0
(II) LoadModule: "nvidia"
(II) Loading /nix/store/qypkrykd93y4810kbygy9mmsxmzm1hif-nvidia-x11-435.21-5.2.13-bin/lib/xorg/modules/drivers/nvidia_drv.so
(II) Module nvidia: vendor="NVIDIA Corporation"
        compiled for 1.6.99.901, module version = 1.0.0
        Module class: X.Org Video Driver
(II) LoadModule: "modesetting"
(II) Loading /nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/drivers/modesetting_drv.so
(II) Module modesetting: vendor="X.Org Foundation"
        compiled for 1.20.5, module version = 1.20.5
        Module class: X.Org Video Driver
        ABI class: X.Org Video Driver, version 24.0
(II) NVIDIA dlloader X Driver  435.21  Sun Aug 25 08:17:08 CDT 2019
(II) NVIDIA Unified Driver for all Supported NVIDIA GPUs
(II) modesetting: Driver for Modesetting Kernel Drivers: kms
xf86EnableIOPorts: failed to set IOPL for I/O (Operation not permitted)
(WW) Falling back to old probe method for modesetting
(II) modeset(0): using default device
(II) systemd-logind: releasing fd for 226:0
(II) Loading sub module "fb"
(II) LoadModule: "fb"
(II) Loading /nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/libfb.so
(II) Module fb: vendor="X.Org Foundation"
        compiled for 1.20.5, module version = 1.0.0
        ABI class: X.Org ANSI C Emulation, version 0.4
(II) Loading sub module "wfb"
(II) LoadModule: "wfb"
(II) Loading /nix/store/dvigfwp5qsbwnlssfdkxl97nhhz4xcyq-xorg-server-1.20.5/lib/xorg/modules/libwfb.so
(II) Module wfb: vendor="X.Org Foundation"
        compiled for 1.20.5, module version = 1.0.0
        ABI class: X.Org ANSI C Emulation, version 0.4
(II) Loading sub module "ramdac"
(II) LoadModule: "ramdac"
(II) Module "ramdac" already built-in
(II) modeset(G1): using drv /dev/dri/card1
(WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
(EE) Screen 0 deleted because of no matching config section.
(II) UnloadModule: "modesetting"
(EE) Device(s) detected, but none match those in the config file.
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
(EE) Please also check the log file at "/dev/null" for additional information.
(EE)
(EE) Server terminated with error (1). Closing log file.
Unable to run X server
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68929
