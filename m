From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sun, 05 Apr 2020 13:33:40 +0000
Message-ID: <25311.c609417621@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-609417621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken GDM:

https://hydra.nixos.org/build/115957916/nixlog/11

Which blocks the channel.

```ShellSession
$ nix-build nixos/release-combined.nix -A nixos.tests.gnome3-xorg.x86_64-linux
[...]
machine # [   17.140888] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: X.Org X Server 1.20.7
machine # [   17.143516] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: X Protocol Version 11, Revision 0
machine # [   17.147588] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Build Operating System: Linux 4.19.69 x86_64
machine # [   17.150918] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Current Operating System: Linux machine 5.4.30 #1-NixOS SMP Thu Apr 2 13:11:03 UTC 2020 x86_64
machine # [   17.155097] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/l3ylsc8lbp6jiyzg0fzknc24a9dvvxr4-nixos-system-machine-20.09.git.8470272d3cc/init regInfo=/nix/store/x74fkam44q3d4whm1r31yrp69faxmzma-closure-info/registration console=ttyS0
machine # [   17.161325] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Build Date: 13 January 2020  10:57:44PM
machine # [   17.165718] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:
machine # [   17.171667] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Current version of pixman: 0.38.4
machine # [   17.175953] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     Before reporting problems, check http://wiki.x.org
machine # [   17.181454] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     to make sure that you have the latest version.
machine # [   17.185099] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Markers: (--) probed, (**) from config file, (==) default setting,
machine # [   17.189133] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     (++) from command line, (!!) notice, (II) informational,
machine # [   17.193325] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
machine # [   17.197645] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (++) Log file: "/dev/null", Time: Sun Apr  5 13:28:34 2020
machine # [   17.203904] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (++) Using config file: "/nix/store/6in2hhmm6qlbc22d2c12qm6lsr4yj279-xserver.conf"
machine # [   17.211724] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Using config directory: "/etc/X11/xorg.conf.d"
machine # [   17.217389] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Using system config directory "/nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/share/X11/xorg.conf.d"
machine # [   17.222528] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) ServerLayout "Layout[all]"
machine # [   17.225627] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) |-->Screen "Screen-modesetting[0]" (0)
machine # [   17.229970] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) |   |-->Monitor "Monitor[0]"
machine # [   17.236651] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) |   |-->Device "Device-modesetting[0]"
machine # [   17.247044] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) Option "DontZap" "on"
machine # [   17.255692] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) Option "AllowMouseOpenFail" "on"
machine # [   17.262344] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Automatically adding devices
machine # [   17.265737] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Automatically enabling devices
machine # [   17.272391] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Automatically adding GPU devices
machine # [   17.283035] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) Max clients allowed: 256, resource mask: 0x1fffff
machine # [   17.318474] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) FontPath set to:
machine # [   17.330109] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/5dc4zibj1ddr240i5sw64kk0byjb9l1h-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,
machine # [   17.334627] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/4shq5nnpdli1xf62z2s25jns5z1k6sfl-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,
machine # [   17.339608] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/3mh58v3rsygp99rw68g3f3ifzjs2sadz-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
machine # [   17.343466] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/6vjpny9hkigm4qbn5w0kzlxh29z4r8yh-font-misc-misc-1.1.2/lib/X11/fonts/misc,
machine # [   17.349916] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/3274clsg5h9zqy8828gvygadn40nhar8-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
machine # [   17.359525] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/iaknszix9ql8vxbvvxbxzp1q1lph7gpi-unifont-13.0.01/share/fonts,
machine # [   17.367275] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/rdgigqgqlkb27pvxkqj2xxjdfaaqq9id-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
machine # [   17.378773] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     /nix/store/c5mpwb43xazg4chhhvy38ngakdrm5gw4-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
machine # [   17.382929] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (**) ModulePath set to "/nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules,/nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/drivers,/nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/extensions,/nix/store/4bw9v8nn9p648y3di31xyfbs0p1zxbfm-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/14rbssgxb87ajmsvv6y2g0l3hfzk75nq-xf86-input-libinput-0.28.2/lib/xorg/modules/input"
machine # [   17.390869] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) The server relies on udev to provide the list of input devices.
machine # [   17.394829] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     If no devices become available, reconfigure udev or disable AutoAddDevices.
machine # [   17.399152] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loader magic: 0x625d40
machine # [   17.405842] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Module ABI versions:
machine # [   17.413073] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     X.Org ANSI C Emulation: 0.4
machine # [   17.415613] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     X.Org Video Driver: 24.1
machine # [   17.418389] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     X.Org XInput driver : 24.1
machine # [   17.422688] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     X.Org Server Extension : 10.0
machine # [   17.426714] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (++) using VT number 2
machine # [   17.431033] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) systemd-logind: took control of session /org/freedesktop/login1/session/_31
machine # [   17.439615] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) xfree86: Adding drm device (/dev/dri/card0)
machine # [   17.445366] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) systemd-logind: failed to take device /dev/dri/card0: Operation not permitted
machine # [   17.448492] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (--) PCI:*(0@0:2:0) 1234:1111:1af4:1100 rev 2, Mem @ 0xfd000000/16777216, 0xfebd0000/4096, BIOS @ 0x????????/131072
machine # [   17.452309] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
machine # [   17.459858] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) "glx" will be loaded by default.
machine # [   17.464961] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) LoadModule: "glx"
machine # [   17.471026] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading /nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/extensions/libglx.so
machine # [   17.478897] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Module glx: vendor="X.Org Foundation"
machine # [   17.482470] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     compiled for 1.20.7, module version = 1.0.0
machine # [   17.485577] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     ABI class: X.Org Server Extension, version 10.0
machine # [   17.489428] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) LoadModule: "modesetting"
machine # [   17.495415] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading /nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/drivers/modesetting_drv.so
machine # [   17.509446] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Module modesetting: vendor="X.Org Foundation"
machine # [   17.514422] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     compiled for 1.20.7, module version = 1.20.7
machine # [   17.517535] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     Module class: X.Org Video Driver
machine # [   17.520950] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     ABI class: X.Org Video Driver, version 24.1
machine # [   17.525011] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
machine # [   17.529210] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): using drv /dev/dri/card0
machine # [   17.532207] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
machine # [   17.536743] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) modeset(0): Depth 24, (==) framebuffer bpp 32
machine # [   17.545573] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) modeset(0): RGB weight 888
machine # [   17.548972] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) modeset(0): Default visual is TrueColor
machine # [   17.552693] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading sub module "glamoregl"
machine # [   17.557371] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) LoadModule: "glamoregl"
machine # [   17.559999] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading /nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/libglamoregl.so
machine # [   17.598043] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Module glamoregl: vendor="X.Org Foundation"
machine # [   17.601790] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     compiled for 1.20.7, module version = 1.0.1
machine # [   17.605138] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     ABI class: X.Org ANSI C Emulation, version 0.4
machine # [   17.608512] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: pci id for fd 14: 1234:1111, driver (null)
machine # [   19.080437] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Refusing to try glamor on llvmpipe
machine # [   19.231853] broken atomic modeset userspace detected, disabling atomic
machine # [   19.092729] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) modeset(0): glamor initialization failed
machine # [   19.095682] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): ShadowFB: preferred NO, enabled NO
machine # [   19.103837] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Output Virtual-1 using monitor section Monitor[0]
machine # [   19.108119] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): EDID for output Virtual-1
machine # [   19.111067] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Manufacturer: RHT  Model: 1234  Serial#: 0
machine # [   19.115056] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Year: 2014  Week: 42
machine # [   19.121926] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): EDID Version: 1.4
machine # [   19.125732] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Digital Display Input
machine # [   19.129971] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): 8 bits per channel
machine # [   19.134119] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Digital interface is DisplayPort
machine # [   19.141644] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Max Image Size [cm]: horiz.: 40  vert.: 30
machine # [   19.163062] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Gamma: 2.20
machine # [   19.166036] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): No DPMS capabilities specified
machine # [   19.169215] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Supported color encodings: RGB 4:4:4
machine # [   19.172304] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Default color space is primary color space
machine # [   19.175539] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): First detailed timing is preferred mode
machine # [   19.180156] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Preferred mode is native pixel format and refresh rate
machine # [   19.186925] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): redX: 0.640 redY: 0.330   greenX: 0.300 greenY: 0.600
machine # [   19.193630] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): blueX: 0.150 blueY: 0.060   whiteX: 0.312 whiteY: 0.329
machine # [   19.197118] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Supported established timings:
machine # [   19.199879] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): 640x480@60Hz
machine # [   19.202574] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): 800x600@60Hz
machine # [   19.205399] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): 1024x768@60Hz
machine # [   19.208150] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Manufacturer's mask: 0
machine # [   19.215429] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Supported standard timings:
machine # [   19.221849] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): #0: hsize: 2048  vsize 1152  refresh: 60  vid: 49377
machine # [   19.227936] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): #1: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
machine # [   19.231680] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Supported detailed timing:
machine # [   19.235137] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): clock: 82.3 MHz   Image Size:  403 x 302 mm
machine # [   19.239264] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): h_active: 1024  h_sync: 1280  h_sync_end 1310 h_blank_end 1382 h_border: 0
machine # [   19.244544] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): v_active: 768  v_sync: 771  v_sync_end 774 v_blanking: 794 v_border: 0
machine # [   19.250791] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Ranges: V min: 50 V max: 125 Hz, H min: 30 H max: 160 kHz, PixClock max 1205 MHz
machine # [   19.261588] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Monitor name: QEMU Monitor
machine # [   19.265270] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Established timings III: (not decoded)
machine # [   19.268896] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Number of EDID sections to follow: 1
machine # [   19.275877] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): EDID (in hex):
machine # [   19.288062] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00ffffffffffff004914341200000000
machine # [   19.297321] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    2a180104a5281e7806ee91a3544c9926
machine # [   19.304877] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    0f5054210800e1c0d1c0010101010101
machine # [   19.331737] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    0101010101012520006641001a30001e
machine # [   19.381549] gdm-autologin][842]: pam_unix(gdm-autologin:session): session closed for user alice
machine # [   19.392917] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    3340932e11000018000000fd00327d1e
machine # [   19.398721] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    a078010a202020202020000000fc0051
machine # [   19.404675] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    454d55204d6f6e69746f720a000000f7
machine # [   19.417317] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    000a004aa22429200000000000000119
machine # [   19.421353] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    02030a00457d6560591f000000000000
machine # [   19.426419] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.429660] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.432455] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.436053] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.440470] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.446097] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    00000000000000000000000000000000
machine # [   19.449974] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0):    000000000000000000000000000000f2
machine # [   19.452835] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Printing probed modes for output Virtual-1
machine # [   19.455659] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1024x768"x75.0   82.29  1024 1280 1310 1382  768 771 774 794 -hsync -vsync (59.5 kHz UeP)
machine # [   19.459371] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 -hsync -vsync (67.5 kHz e)
machine # [   19.463772] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
machine # [   19.468467] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1600x1200"x60.0  162.00  1600 1664 1856 2160  1200 1201 1204 1250 +hsync +vsync (75.0 kHz e)
machine # [   19.473987] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1680x1050"x60.0  146.25  1680 1784 1960 2240  1050 1053 1059 1089 -hsync +vsync (65.3 kHz e)
machine # [   19.480962] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1400x1050"x60.0  121.75  1400 1488 1632 1864  1050 1053 1057 1089 -hsync +vsync (65.3 kHz e)
machine # [   19.484489] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)
machine # [   19.487570] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1440x900"x59.9  106.50  1440 1520 1672 1904  900 903 909 934 -hsync +vsync (55.9 kHz e)
machine # [   19.490515] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1280x960"x60.0  108.00  1280 1376 1488 1800  960 961 964 1000 +hsync +vsync (60.0 kHz e)
machine # [   19.493634] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1360x768"x60.0   85.50  1360 1424 1536 1792  768 771 777 795 +hsync +vsync (47.7 kHz e)
machine # [   19.497770] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1280x768"x59.9   79.50  1280 1344 1472 1664  768 771 778 798 -hsync +vsync (47.8 kHz e)
machine # [   19.504752] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz e)
machine # [   19.510363] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
machine # [   19.515226] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "640x480"x60.0   25.20  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
machine # [   19.518334] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
machine # [   19.521330] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Output Virtual-1 connected
machine # [   19.523537] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Using user preference for initial modes
machine # [   19.526126] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) modeset(0): Output Virtual-1 using initial mode 1024x768 +0+0
machine # [   19.529095] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) modeset(0): Using gamma correction (1.0, 1.0, 1.0)
machine # [   19.532496] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (==) modeset(0): DPI set to (96, 96)
machine # [   19.537388] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading sub module "fb"
machine # [   19.541130] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) LoadModule: "fb"
machine # [   19.545439] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Loading /nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/lib/xorg/modules/libfb.so
machine # [   19.548477] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (II) Module fb: vendor="X.Org Foundation"
machine # [   19.550699] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     compiled for 1.20.7, module version = 1.0.0
machine # [   19.552972] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:     ABI class: X.Org ANSI C Emulation, version 0.4
machine # [   19.555371] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) modeset(0): drmSetMaster failed: Permission denied
machine # [   19.558677] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE)
machine # [   19.561022] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Fatal server error:
machine # [   19.565043] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) AddScreen/ScreenInit failed for driver 0
machine # [   19.569928] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE)
machine # [   19.574757] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE)
machine # [   19.578702] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Please consult the The X.Org Foundation support
machine # [   19.581434] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:      at http://wiki.x.org
machine # [   19.583401] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]:  for help.
machine # [   19.585129] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) Please also check the log file at "/dev/null" for additional information.
machine # [   19.587877] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE)
machine # [   19.589690] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: (EE) Server terminated with error (1). Closing log file.
machine # [   19.593475] /nix/store/m2xfn00ry7vlys3i4y3pkw9jjskjyq0y-gdm-3.34.1/libexec/gdm-x-session[863]: Unable to run X server
```
