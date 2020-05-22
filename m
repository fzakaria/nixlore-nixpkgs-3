From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 02:20:11 +0000
Message-ID: <88035.c632441266@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632441266
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get it running on KDE randomly... Wondering if it has something to do with startup, here's the journalctl when I can vs can't use xpra without the xdg error.

[journalctl_on_success.log](https://github.com/NixOS/nixpkgs/files/4665752/journalctl_start.log)

[journalctl when xpra won't launch.log](https://github.com/NixOS/nixpkgs/files/4665804/xpra_fails.log)

Client log
```

❯ DISPLAY=:0 xpra attach :100
2020-05-21 18:48:20,344 Xpra GTK3 X11 client version 4.0.1-r26380 64-bit
2020-05-21 18:48:20,359  running on Linux
2020-05-21 18:48:20,360  window manager is 'KWin'
2020-05-21 18:48:20,709 GStreamer version 1.16.2 for Python 3.7.7 64-bit
2020-05-21 18:48:20,732 Warning: failed to load the GTK3 notification class
2020-05-21 18:48:20,732  Namespace Notify not available
2020-05-21 18:48:20,858 No OpenGL_accelerate module loaded: No module named 'OpenGL_accelerate'
Gtk-Message: 18:48:21.049: Failed to load module "appmenu-gtk-module"
2020-05-21 18:48:21,082 OpenGL enabled with GeForce GTX 1070/PCIe/SSE2
2020-05-21 18:48:21,142 Error: cannot watch for video device changes without pyinotify:
2020-05-21 18:48:21,142  No module named 'pyinotify'
2020-05-21 18:48:21,171  keyboard settings: rules=evdev, model=pc104, layout=us
2020-05-21 18:48:21,184  desktop size is 2560x1440 with 1 screen:
2020-05-21 18:48:21,184   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24
2020-05-21 18:48:21,184     DEL DP-0 (598x336 mm - DPI: 108x108)
2020-05-21 18:48:21,387 enabled fast mmap transfers using 256MB shared memory area
2020-05-21 18:48:21,387 enabled remote logging
2020-05-21 18:48:21,388 Xpra GTK3 X11 server version 4.0.1-r26380 64-bit
2020-05-21 18:48:21,388  running on Linux
2020-05-21 18:48:21,394 Attached to socket:///run/user/1000/xpra/nixos-100
2020-05-21 18:48:21,394  (press Control-C to detach)

2020-05-21 18:48:21,577 sound output found 2 audio output devices:
2020-05-21 18:48:21,578 sound output  * GP104 High Definition Audio Controller Digital Stereo (HDMI 2)
2020-05-21 18:48:21,578 sound output    alsa_output.pci-0000_01_00.1.hdmi-stereo-extra1
2020-05-21 18:48:21,578 sound output  * Built-in Audio Analog Stereo
2020-05-21 18:48:21,578 sound output    alsa_output.pci-0000_00_1f.3.analog-stereo
2020-05-21 18:48:21,578 sound output  to select a specific one,
2020-05-21 18:48:21,578 sound output  use the environment variable 'XPRA_PULSE_SINK_DEVICE_NAME'
2020-05-21 18:48:21,578 sound output using default pulseaudio device
2020-05-21 18:48:21,627 server does not support xi input devices
2020-05-21 18:48:21,628  server uses: xtest
2020-05-21 18:48:22,091 sound output using 'opus' audio codec
2020-05-21 18:48:22,388 Error: cannot access the list of printers
2020-05-21 18:48:22,388  failed to connect to server
```
Server log
```
2020-05-21 18:47:19,810 cannot use uinput for virtual devices:[0m
2020-05-21 18:47:19,810  [Errno 19] Failed to open the uinput device: No such device[0m

X.Org X Server 1.20.8
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.19.116 x86_64 
Current Operating System: Linux nixos 5.4.41 #1-NixOS SMP Thu May 14 05:58:30 UTC 2020 x86_64
Kernel command line: BOOT_IMAGE=(hd3,gpt5)//kernels/klvgkx3kqs80qfi09h9q4d4r6r41bmfp-linux-5.4.41-bzImage systemConfig=/nix/store/rr45dzbsqmzdm4hhhp06w3j06cbvfmm5-nixos-system-nixos-20.03.1926.f45ccd9d20b init=/nix/store/rr45dzbsqmzdm4hhhp06w3j06cbvfmm5-nixos-system-nixos-20.03.1926.f45ccd9d20b/init loglevel=4
Build Date: 29 March 2020  08:21:49PM
 
Current version of pixman: 0.38.4
	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/Xorg.:100.log", Time: Thu May 21 18:47:19 2020
(++) Using config file: "/nix/store/6h3dizb1gak30n2n5rpy4wj35lzkmncv-xpra-4.0.1/etc/xpra/xorg.conf"
(==) Using system config directory "/nix/store/kkad13y3nkxw9grhw4jca6nsf38lhb2m-xorg-server-1.20.8/share/X11/xorg.conf.d"
[33m2020-05-21 18:47:21,898 Warning: failed to create socket directory '/run/xpra'[0m
[33m2020-05-21 18:47:21,898  [Errno 13] Permission denied: '/run/xpra'[0m
2020-05-21 18:47:21,899 created unix domain socket '/run/user/1000/xpra/nixos-100'[0m
2020-05-21 18:47:21,899 cannot create group socket '/run/xpra/nixos-100'[0m
2020-05-21 18:47:21,899  [Errno 2] No such file or directory[0m
2020-05-21 18:47:21,899  /run/xpra does not exist[0m
2020-05-21 18:47:21,960 pointer device emulation using XTest[0m
Gtk-Message: 18:47:21.983: Failed to load module "appmenu-gtk-module"
2020-05-21 18:47:22,002 serving html content from '/nix/store/6h3dizb1gak30n2n5rpy4wj35lzkmncv-xpra-4.0.1/share/xpra/www'[0m
[33m2020-05-21 18:47:22,038 Warning: failed to load the mdns publisher[0m
[33m2020-05-21 18:47:22,038  No module named 'avahi'[0m
[33m2020-05-21 18:47:22,039  either install the 'python-avahi' module[0m
[33m2020-05-21 18:47:22,039  or use the 'mdns=no' option[0m
2020-05-21 18:47:22,049 D-Bus notification forwarding is available[0m
2020-05-21 18:47:22,056 pulseaudio server started with pid 1918[0m
2020-05-21 18:47:22,057  private server socket path:[0m
2020-05-21 18:47:22,057  '/run/user/1000/xpra/pulse-100/pulse/native'[0m
E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
E: [pulseaudio] module.c: Failed to open module "module-x11-publish".
2020-05-21 18:47:22,251 GStreamer version 1.16.2 for Python 3.7.7 64-bit[0m

(Xpra:1898): Gtk-CRITICAL **: 18:47:22.305: gtk_widget_realize: assertion 'widget->priv->anchored || GTK_IS_INVISIBLE (widget)' failed
[33m2020-05-21 18:47:22,312 Warning: webcam forwarding is disabled[0m
[33m2020-05-21 18:47:22,312  the virtual video directory '/sys/devices/virtual/video4linux' was not found[0m
[33m2020-05-21 18:47:22,312  make sure that the 'v4l2loopback' kernel module is installed and loaded[0m
2020-05-21 18:47:22,312 found 0 virtual video devices for webcam forwarding[0m
[31m2020-05-21 18:47:22,322 Error: lpinfo command failed to run[0m
[31m2020-05-21 18:47:22,322  [Errno 2] No such file or directory: '/usr/sbin/lpinfo': '/usr/sbin/lpinfo'[0m
[31m2020-05-21 18:47:22,322  command used: '/usr/sbin/lpinfo --make-and-model Generic PDF Printer -m'[0m
2020-05-21 18:47:22,322 printer forwarding enabled using postscript[0m
[33m2020-05-21 18:47:22,324 Warning: cannot watch for application menu changes without pyinotify:[0m
[33m2020-05-21 18:47:22,324  No module named 'pyinotify'[0m
2020-05-21 18:47:22,346 xpra is ready.[0m
2020-05-21 18:47:22,346 xpra GTK3 X11 version 4.0.1-r26380 64-bit[0m
2020-05-21 18:47:22,429  uid=1000 (mjlbach), gid=100 (users)[0m
2020-05-21 18:47:22,429  running with pid 1898 on Linux[0m
2020-05-21 18:47:22,430  connected to X11 display :100 with 24 bit colors[0m
[33m2020-05-21 18:47:22,813 Warning: icon is quite large (3408 KB):[0m
[33m2020-05-21 18:47:22,813  '/home/mjlbach/.nix-profile/share/icons/hicolor/scalable/apps/fr.handbrake.ghb.svg'[0m
2020-05-21 18:47:23,582 15.5GB of system memory[0m
2020-05-21 18:47:23,830 OpenGL is supported on display ':100'[0m
2020-05-21 18:48:21,215 New unix-domain connection received[0m
2020-05-21 18:48:21,215  on '/run/user/1000/xpra/nixos-100'[0m
2020-05-21 18:48:21,218 Handshake complete; enabling connection[0m
2020-05-21 18:48:21,231  mmap is enabled using 256MB area in /run/user/1000/xpra/xpra.q4t0lh2i.mmap[0m
2020-05-21 18:48:21,232 Python/GTK3 Linux tty client version 4.0.1-r26380 64-bit[0m
2020-05-21 18:48:21,232  OpenGL is enabled with GeForce GTX 1070/PCIe/SSE2[0m
2020-05-21 18:48:21,232  connected from 'nixos' as 'mjlbach'[0m
2020-05-21 18:48:21,287 setting key repeat rate from client: 600ms delay / 40ms interval[0m
2020-05-21 18:48:21,288 setting keymap: [0m
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
Errors from xkbcomp are not fatal to the X server
2020-05-21 18:48:21,300 setting keyboard layout to 'us'[0m
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
Errors from xkbcomp are not fatal to the X server
2020-05-21 18:48:21,346  client root window size is 2560x1440 with 1 display:[0m
2020-05-21 18:48:21,346   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24[0m
2020-05-21 18:48:21,347     DEL DP-0 (598x336 mm - DPI: 108x108)[0m
2020-05-21 18:48:21,370 server virtual display now set to 2560x1440[0m
2020-05-21 18:48:21,374  automatic picture encoding enabled, also available:[0m
2020-05-21 18:48:21,374   h264, vp9, vp8, png, png/P, png/L, webp, rgb24, rgb32, jpeg, h265, mpeg1, mpeg2[0m
2020-05-21 18:48:21,388 client   1 @01.044 Xpra GTK3 X11 server version 4.0.1-r26380 64-bit[0m
2020-05-21 18:48:21,389 client   1 @01.044  running on Linux[0m
2020-05-21 18:48:21,389 DPI set to 108 x 107[0m
2020-05-21 18:48:21,396 client   1 @01.049 Attached to socket:///run/user/1000/xpra/nixos-100[0m
2020-05-21 18:48:21,397 client   1 @01.049  (press Control-C to detach)[0m
2020-05-21 18:48:21,628 client   1 @01.283 server does not support xi input devices[0m
2020-05-21 18:48:21,628 client   1 @01.283  server uses: xtest[0m
2020-05-21 18:48:21,655 using pulseaudio device:[0m
2020-05-21 18:48:21,656  'Monitor of Xpra Speaker'[0m
2020-05-21 18:48:22,170 New unix-domain connection received[0m
2020-05-21 18:48:22,171  on '/run/user/1000/xpra/nixos-100'[0m
2020-05-21 18:48:22,347 sound source using 'opus' audio codec
[31m2020-05-21 18:48:22,389 client   1 @02.044 Error: cannot access the list of printers[0m
[31m2020-05-21 18:48:22,389 client   1 @02.044  failed to connect to server[0m
```
![image](https://user-images.githubusercontent.com/13316262/82624701-15206400-9b98-11ea-8fb5-12b15cfb0de7.png)
