From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: fixes for xorg.conf and use xf86videodummy from xorg
Date: Wed, 01 Apr 2020 19:52:27 +0000
Message-ID: <83853.c607457432@nixpkgs.nixlore.dev>
In-Reply-To: <83853@nixpkgs.nixlore.dev>
References: <83853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83853#issuecomment-607457432
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out:
```                                                                     
❯ xpra start --daemon=no --fake-xinerama=no :10
2020-04-01 12:45:38,573 cannot use uinput for virtual devices:
2020-04-01 12:45:38,574  [Errno 19] Failed to open the uinput device: No such device

X.Org X Server 1.20.7
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.19.69 x86_64 
Current Operating System: Linux nixos 4.19.113 #1-NixOS SMP Wed Mar 25 07:06:15 UTC 2020 x86_64
Kernel command line: BOOT_IMAGE=(hd2,gpt5)//kernels/jg9gfc84svh76nkj2am2jxq977bqd2k8-linux-4.19.113-bzImage systemConfig=/nix/store/hfcfvla3hnyvph4a2skv0qy5c2d06xd0-nixos-system-nixos-19.09.2343.856dbd1a5c7 init=/nix/store/hfcfvla3hnyvph4a2skv0qy5c2d06xd0-nixos-system-nixos-19.09.2343.856dbd1a5c7/init loglevel=4
Build Date: 13 January 2020  10:57:44PM
 
Current version of pixman: 0.38.4
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/Xorg.:10.log", Time: Wed Apr  1 12:45:38 2020
(++) Using config file: "/nix/store/bfwh15sm53jis9jq24l7j940pqalw8zz-xpra-3.0.7/etc/xpra/xorg.conf"
(==) Using system config directory "/nix/store/s5mji17miyfq819i5qmdb79dpp0qlcvm-xorg-server-1.20.7/share/X11/xorg.conf.d"

2020-04-01 12:45:41,028 Warning: failed to create socket directory '/run/xpra'
2020-04-01 12:45:41,028  [Errno 13] Permission denied: '/run/xpra'
2020-04-01 12:45:41,028 created unix domain socket '/run/user/1000/xpra/nixos-10'
2020-04-01 12:45:41,028 cannot create group socket '/run/xpra/nixos-10'
2020-04-01 12:45:41,028  [Errno 2] No such file or directory
2020-04-01 12:45:41,028  /run/xpra does not exist
2020-04-01 12:45:41,084 pointer device emulation using XTest
2020-04-01 12:45:41,117 serving html content from '/nix/store/bfwh15sm53jis9jq24l7j940pqalw8zz-xpra-3.0.7/share/xpra/www'
2020-04-01 12:45:41,451 OpenGL is supported on display ':10'
2020-04-01 12:45:41,471 Warning: failed to load the mdns publisher
2020-04-01 12:45:41,471  No module named 'avahi'
2020-04-01 12:45:41,471  either install the 'python-avahi' module
2020-04-01 12:45:41,471  or use the 'mdns=no' option
2020-04-01 12:45:41,485 D-Bus notification forwarding is available
2020-04-01 12:45:41,493 pulseaudio server started with pid 22339
2020-04-01 12:45:41,493  private server socket path:
2020-04-01 12:45:41,493  '/run/user/1000/xpra/pulse-10/pulse/native'
E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
E: [pulseaudio] module.c: Failed to open module "module-x11-publish".

** (gst-plugin-scanner:22346): CRITICAL **: 12:45:41.837: Couldn't g_module_open libpython. Reason: /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory

** (gst-plugin-scanner:22346): CRITICAL **: 12:45:41.852: Couldn't g_module_open libpython. Reason: /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory
2020-04-01 12:45:41,986 GStreamer version 1.16.2 for Python 3.7.6 64-bit

(Xpra:22321): Gtk-CRITICAL **: 12:45:42.001: gtk_widget_realize: assertion 'widget->priv->anchored || GTK_IS_INVISIBLE (widget)' failed
2020-04-01 12:45:42,018 xpra is ready.
2020-04-01 12:45:42,019 xpra GTK3 X11 version 3.0.7-r25629 64-bit
2020-04-01 12:45:42,042  uid=1000 (mjlbach), gid=100 (users)
2020-04-01 12:45:42,042  running with pid 22321 on Linux
2020-04-01 12:45:42,043  connected to X11 display :10 with 24 bit colors
2020-04-01 12:45:42,070 Warning: webcam forwarding is disabled
2020-04-01 12:45:42,070  the virtual video directory '/sys/devices/virtual/video4linux' was not found
2020-04-01 12:45:42,070  make sure that the 'v4l2loopback' kernel module is installed and loaded
2020-04-01 12:45:42,070 found 0 virtual video devices for webcam forwarding
2020-04-01 12:45:42,078 Error: lpinfo command failed to run
2020-04-01 12:45:42,078  [Errno 2] No such file or directory: '/usr/sbin/lpinfo': '/usr/sbin/lpinfo'
2020-04-01 12:45:42,078  command used: '/usr/sbin/lpinfo --make-and-model Generic PDF Printer -m'
2020-04-01 12:45:42,082 printer forwarding enabled using postscript
2020-04-01 12:45:42,082 Warning: cannot watch for application menu changes without pyinotify:
2020-04-01 12:45:42,082  No module named 'pyinotify'
2020-04-01 12:45:43,253 Warning: icon is quite large (3408 KB):
2020-04-01 12:45:43,253  '/home/mjlbach/.nix-profile/share/icons/hicolor/scalable/apps/fr.handbrake.ghb.svg'

2020-04-01 12:45:45,528 15.5GB of system memory

2020-04-01 12:45:49,923 New unix-domain connection received
2020-04-01 12:45:49,923  on '/run/user/1000/xpra/nixos-10'
^C
2020-04-01 12:45:53,139 got signal SIGINT
2020-04-01 12:45:53,139 exiting
2020-04-01 12:45:53,140 removing private directory '/run/user/1000/xpra/pulse-10'
2020-04-01 12:45:53,141 killing xvfb with pid 22324
2020-04-01 12:45:53,141 removing socket '/run/user/1000/xpra/nixos-10'
(II) Server terminated successfully (0). Closing log file.
```

Seems like it starts now at least! Having some issues combining with vglrun which may be separate.
