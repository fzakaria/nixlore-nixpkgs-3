From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slim takes 2.5 minutes to start manually
Date: Mon, 01 Jan 2018 20:03:10 +0000
Message-ID: <33289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33289
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When `services.xserver.autorun = false;`, starting the DM from tty takes multiple minutes. During that time, I see only a black screen. If I have `autorun = true` then the DM starts up within seconds of me seeing the tty and there is no multi-minute hang  on a black screen.

I've tried this with both slim and sddm. Only slim takes so long to start; sddm renders within a few seconds. Furthermore, I have tried starting slim, waiting for it to show, then killing it and starting it again. It always takes this long to start; not just the first time around.

### display-manager journal
```text
Jn 01 11:43:51 oryx systemd[1]: Starting X11 Server...
Jan 01 11:43:51 oryx systemd[1]: Started X11 Server.
Jan 01 11:43:52 oryx display-manager[1596]: /nix/store/k2608din3wrrn5cfy3hknmd6dmb6qhdw-xsession "none+i3" - none+i3
Jan 01 11:43:52 oryx display-manager[1596]: /nix/store/k2608din3wrrn5cfy3hknmd6dmb6qhdw-xsession "none+i3" - none+i3
Jan 01 11:43:52 oryx display-manager[1596]: /nix/store/yqdj7a785sbfi8wci68b0ki27j8ynlij-xauth-1.0.10/bin/xauth:  file /var/run/slim.auth does not e
xist
Jan 01 11:43:52 oryx display-manager[1596]: X.Org X Server 1.19.5
Jan 01 11:43:52 oryx display-manager[1596]: Release Date: 2017-10-12
Jan 01 11:43:52 oryx display-manager[1596]: X Protocol Version 11, Revision 0
Jan 01 11:43:52 oryx display-manager[1596]: Build Operating System: Linux 4.9.52 x86_64
Jan 01 11:43:52 oryx display-manager[1596]: Current Operating System: Linux oryx 4.14.9 #1-NixOS SMP Mon Dec 25 13:26:48 UTC 2017 x86_64
Jan 01 11:43:52 oryx display-manager[1596]: Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/zxcnnsj33bl5m6k7k4w0bpaar0wi1q9f-linux-4.14.9/bz
Image systemConfig=/nix/store/n8cglf81k3wm3iavnngpb9zmxb5whhp9-nixos-system-oryx-17.09.2498.a9ffb7b0b5a init=/nix/store/n8cglf81k3wm3iavnngpb9zmxb5
whhp9-nixos-system-oryx-17.09.2498.a9ffb7b0b5a/init boot.shell_on_fail page_poison=1 vsyscall=none nohibernate loglevel=4
Jan 01 11:43:52 oryx display-manager[1596]: Build Date: 10 December 2017  12:58:26PM
Jan 01 11:43:52 oryx display-manager[1596]:
Jan 01 11:43:52 oryx display-manager[1596]: Current version of pixman: 0.34.0an 01 11:43:52 oryx display-manager[1596]:         Before reporting problems, check http://wiki.x.org
Jan 01 11:43:52 oryx display-manager[1596]:         to make sure that you have the latest version.
Jan 01 11:43:52 oryx display-manager[1596]: Markers: (--) probed, (**) from config file, (==) default setting,
Jan 01 11:43:52 oryx display-manager[1596]:         (++) from command line, (!!) notice, (II) informational,
Jan 01 11:43:52 oryx display-manager[1596]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 01 11:43:52 oryx display-manager[1596]: (++) Log file: "/dev/null", Time: Mon Jan  1 11:43:52 2018
Jan 01 11:43:52 oryx display-manager[1596]: (++) Using config file: "/nix/store/230n83hgyllg4sjanxxvlawq4mg73qax-xserver.conf"
Jan 01 11:43:52 oryx display-manager[1596]: (==) Using config directory: "/etc/X11/xorg.conf.d"
Jan 01 11:43:52 oryx display-manager[1596]: (==) Using system config directory "/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/shar
e/X11/xorg.conf.d"
Jan 01 11:43:52 oryx display-manager[1596]: (==) ServerLayout "Layout[all]"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-ati[0]" (0)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-ati[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-ati[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-cirrus[0]" (1)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-cirrus[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-cirrus[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-intel[0]" (2)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-intel[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-intel[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-vesa[0]" (3)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-vesa[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-vesa[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-vmware[0]" (4)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-vmware[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-vmware[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) |-->Screen "Screen-modesetting[0]" (5)
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Monitor "<default monitor>"
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-modesetting[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-modesetting[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) Option "DontZap" "on"
Jan 01 11:43:52 oryx display-manager[1596]: (**) Option "AllowMouseOpenFail" "on"
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically adding devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically enabling devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically adding GPU devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jan 01 11:43:53 oryx display-manager[1596]: (**) FontPath set to:
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/3ahi3dkvr5mflhm29ncsrcxrjz58pq5l-terminus-font-4.46/share/fonts/terminus,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/gshpl3arjh2lxhrhw62xm3h1ir3gbrj3-unifont-10.0.04/share/fonts,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/2wpxdw4licrciq8yc77w691d4sm8asb1-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/font$
/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/w31cvw9p12bmvsbvfjqlh8nznz7givwk-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts$
75dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/bf2pd0d70lr2cx3sw9b1s5ygn6zw5y9h-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/944gxil8z5nb6xzzwwrv63ngjjwish3m-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/bgw9h19zfg3nhanrkncbi290zqrwsw7p-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/gshpl3arjh2lxhrhw62xm3h1ir3gbrj3-unifont-10.0.04/share/fonts,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/b9jkljkarkz74ncfk2n8p3pr9gkcp0nd-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/w8nsmdp69rrpc0nildl7zv9h16hd3pl8-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jan 01 11:43:53 oryx display-manager[1596]: (**) ModulePath set to "/nix/store/612bb8rrgx25wqxck34ls97ahilx20kd-xf86-video-ati-7.9.0/lib/xorg/modu$
es/drivers,/nix/store/ww721qzpcavjbjnl0mjanzg8ysvwqvn6-xf86-video-cirrus-1.5.3/lib/xorg/modules/drivers,/nix/store/5sihw3ksgsxwbjyxw5a7c4h9g892iha$
-xf86-video-intel-2017-04-18/lib,/nix/store/5sihw3ksgsxwbjyxw5a7c4h9g892ihad-xf86-video-intel-2017-04-18/lib/xorg/modules/drivers,/nix/store/wkh5j$
4s81akp8mjmd0z0g208g8in9rw-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers,/nix/store/6yhq8ihrhg0nhv5ds9v4w0m12lpa6g0x-xf86-video-vmware-13.2.1/lib$
xorg/modules/drivers,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/lib/xorg/modules,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-x$
rg-server-1.19.5/lib/xorg/modules/drivers,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/lib/xorg/modules/extensions,/nix/store/s7$
qwfqhka1dcahxvk1c72cfayqnllgb-xf86-input-evdev-2.10.5/lib/xorg/modules/input,/nix/store/ql2j2z12vg7775vl34rr5l04qn6gkf89-xf86-input-libinput-0.25.$
/lib/xorg/modules/input"
Jan 01 11:43:53 oryx display-manager[1596]: (II) The server relies on udev to provide the list of input devices.
Jan 01 11:43:53 oryx display-manager[1596]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jn 01 11:43:53 oryx display-manager[1596]: (II) Loader magic: 0x823d60
Jan 01 11:43:53 oryx display-manager[1596]: (II) Module ABI versions:
Jan 01 11:43:53 oryx display-manager[1596]:         X.Org ANSI C Emulation: 0.4
Jan 01 11:43:52 oryx display-manager[1596]: (**) |   |-->Device "Device-modesetting[0]"
Jan 01 11:43:52 oryx display-manager[1596]: (==) No monitor specified for screen "Screen-modesetting[0]".
Jan 01 11:43:52 oryx display-manager[1596]:         Using a default monitor configuration.
Jan 01 11:43:52 oryx display-manager[1596]: (**) Option "DontZap" "on"
Jan 01 11:43:52 oryx display-manager[1596]: (**) Option "AllowMouseOpenFail" "on"
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically adding devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically enabling devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Automatically adding GPU devices
Jan 01 11:43:52 oryx display-manager[1596]: (==) Max clients allowed: 256, resource mask: 0x1fffff
Jan 01 11:43:53 oryx display-manager[1596]: (**) FontPath set to:
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/3ahi3dkvr5mflhm29ncsrcxrjz58pq5l-terminus-font-4.46/share/fonts/terminus,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/gshpl3arjh2lxhrhw62xm3h1ir3gbrj3-unifont-10.0.04/share/fonts,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/2wpxdw4licrciq8yc77w691d4sm8asb1-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts
/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/w31cvw9p12bmvsbvfjqlh8nznz7givwk-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/
75dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/bf2pd0d70lr2cx3sw9b1s5ygn6zw5y9h-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/944gxil8z5nb6xzzwwrv63ngjjwish3m-font-misc-misc-1.1.2/lib/X11/fonts/misc,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/bgw9h19zfg3nhanrkncbi290zqrwsw7p-font-cursor-misc-1.0.3/lib/X11/fonts/misc,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/gshpl3arjh2lxhrhw62xm3h1ir3gbrj3-unifont-10.0.04/share/fonts,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/b9jkljkarkz74ncfk2n8p3pr9gkcp0nd-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,
Jan 01 11:43:53 oryx display-manager[1596]:         /nix/store/w8nsmdp69rrpc0nildl7zv9h16hd3pl8-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi
Jan 01 11:43:53 oryx display-manager[1596]: (**) ModulePath set to "/nix/store/612bb8rrgx25wqxck34ls97ahilx20kd-xf86-video-ati-7.9.0/lib/xorg/modul
es/drivers,/nix/store/ww721qzpcavjbjnl0mjanzg8ysvwqvn6-xf86-video-cirrus-1.5.3/lib/xorg/modules/drivers,/nix/store/5sihw3ksgsxwbjyxw5a7c4h9g892ihad
-xf86-video-intel-2017-04-18/lib,/nix/store/5sihw3ksgsxwbjyxw5a7c4h9g892ihad-xf86-video-intel-2017-04-18/lib/xorg/modules/drivers,/nix/store/wkh5jr
4s81akp8mjmd0z0g208g8in9rw-xf86-video-vesa-2.3.4/lib/xorg/modules/drivers,/nix/store/6yhq8ihrhg0nhv5ds9v4w0m12lpa6g0x-xf86-video-vmware-13.2.1/lib/
xorg/modules/drivers,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/lib/xorg/modules,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xo
rg-server-1.19.5/lib/xorg/modules/drivers,/nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/lib/xorg/modules/extensions,/nix/store/s7h
qwfqhka1dcahxvk1c72cfayqnllgb-xf86-input-evdev-2.10.5/lib/xorg/modules/input,/nix/store/ql2j2z12vg7775vl34rr5l04qn6gkf89-xf86-input-libinput-0.25.1
/lib/xorg/modules/input"
Jan 01 11:43:53 oryx display-manager[1596]: (II) The server relies on udev to provide the list of input devices.
Jan 01 11:43:53 oryx display-manager[1596]:         If no devices become available, reconfigure udev or disable AutoAddDevices.
Jan 01 11:43:53 oryx display-manager[1596]: (II) Loader magic: 0x823d60
Jan 01 11:43:53 oryx display-manager[1596]: (II) Module ABI versions:
Jan 01 11:43:53 oryx display-manager[1596]:         X.Org ANSI C Emulation: 0.4an 01 11:43:53 oryx display-manager[1596]:         X.Org Video Driver: 23.0
Jan 01 11:43:53 oryx display-manager[1596]:         X.Org XInput driver : 24.1
Jan 01 11:43:53 oryx display-manager[1596]:         X.Org Server Extension : 10.0
Jan 01 11:43:53 oryx display-manager[1596]: (++) using VT number 2
Jan 01 11:43:53 oryx display-manager[1596]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Jan 01 11:43:53 oryx display-manager[1596]: (II) xfree86: Adding drm device (/dev/dri/card0)
Jan 01 11:43:53 oryx display-manager[1596]: (--) PCI:*(0:2:0:0) 1002:9480:1028:02eb rev 0, Mem @ 0xd0000000/268435456, 0xcfef0000/65536, I/O @ 0x00002000/256, BIOS @ 0x????????/131072
Jan 01 11:43:53 oryx display-manager[1596]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Jan 01 11:43:53 oryx display-manager[1596]: (II) "glx" will be loaded by default.
Jan 01 11:43:53 oryx display-manager[1596]: (II) LoadModule: "glx"
Jan 01 11:43:53 oryx display-manager[1596]: (II) Loading /nix/store/9sf4cf61kqv590a2mlgl8296sghgk4j4-xorg-server-1.19.5/lib/xorg/modules/extensions/libglx.so
Jan 01 11:43:53 oryx display-manager[1596]: (II) Module glx: vendor="X.Org Foundation"
Jan 01 11:43:53 oryx display-manager[1596]:         compiled for 1.19.5, module version = 1.0.0
Jan 01 11:43:53 oryx display-manager[1596]:         ABI class: X.Org Server Extension, version 10.0
Jan 01 11:43:53 oryx display-manager[1596]: (II) LoadModule: "ati"
Jan 01 11:43:53 oryx display-manager[1596]: (II) Loading /nix/store/612bb8rrgx25wqxck34ls97ahilx20kd-xf86-video-ati-7.9.0/lib/xorg/modules/drivers/ati_drv.so
Jan 01 11:43:53 oryx display-manager[1596]: (II) Module ati: vendor="X.Org Foundation"
Jan 01 11:43:53 oryx display-manager[1596]:         compiled for 1.19.5, module version = 7.9.0
Jan 01 11:43:53 oryx display-manager[1596]:         Module class: X.Org Video Driver
Jan 01 11:43:53 oryx display-manager[1596]:         ABI class: X.Org Video Driver, version 23.0
Jan 01 11:43:53 oryx display-manager[1596]: (II) LoadModule: "radeon"
Jan 01 11:43:53 oryx display-manager[1596]: (II) Loading /nix/store/612bb8rrgx25wqxck34ls97ahilx20kd-xf86-video-ati-7.9.0/lib/xorg/modules/drivers/radeon_drv.so
Jan 01 11:43:53 oryx display-manager[1596]: (II) Module radeon: vendor="X.Org Foundation"
Jan 01 11:43:53 oryx display-manager[1596]:         compiled for 1.19.5, module version = 7.9.0
Jan 01 11:43:53 oryx display-manager[1596]:         Module class: X.Org Video Driver
Jan 01 11:46:06 oryx display-manager[1596]: slim: waiting for X server to begin accepting connections.
```
My X configs: https://github.com/jeaye/nix-files/blob/73f47be6f02739e4220c9f519458daf6445e62d8/workstation/service/x11.nix

### Steps to reproduce
Set `autorun = false`, enable slim, `nixos-build switch`, reboot, log into tty (root or normal user, doesn't matter), and `sudo systemctl start display-manager`. Time how long it takes to see the login prompt.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.9, NixOS, 17.09.2498.a9ffb7b0b5a (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2498.a9ffb7b0b5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33289
