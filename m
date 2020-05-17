From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xpra: fails to attach on KDE Plasma
Date: Sun, 17 May 2020 23:01:41 +0000
Message-ID: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Xpra fails to attach with the latest xpra fixes applied.

Discussion moved from #87985

cc:
@lourkeur

**To Reproduce**
Steps to reproduce the behavior:
1. Apply #87985 and #87982
2. pkill -9 -f xpra
3. xpra start :100
4. DISPLAY=:100 konsole
5. DISPLAY=:0 xpra attach :100

Server logs
```
❯ cat /run/user/1000/xpra/:100.log
2020-05-17 15:43:20,218 cannot use uinput for virtual devices:
2020-05-17 15:43:20,218  [Errno 19] Failed to open the uinput device: No such device

X.Org X Server 1.20.8
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.19.116 x86_64
Current Operating System: Linux nixos 5.4.40 #1-NixOS SMP Sun May 10 08:31:34 UTC 2020 x86_64
Kernel command line: BOOT_IMAGE=(hd3,gpt5)//kernels/6qpnq849fqb43dq98lkab66jxaw30c8z-linux-5.4.40-bzImage systemConfig=/nix/store/56z0nwdpv5bl2f1mhm8711dyq7f4fla7-nixos-system-nixos-20.03.1853.7829e5791ba init=/nix/store/56z0nwdpv5bl2f1mhm8711dyq7f4fla7-nixos-system-nixos-20.03.1853.7829e5791ba/init loglevel=4
Build Date: 29 March 2020  08:21:49PM

Current version of pixman: 0.38.4
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/Xorg.:100.log", Time: Sun May 17 15:43:20 2020
(++) Using config file: "/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/etc/xpra/xorg.conf"
(==) Using system config directory "/nix/store/kkad13y3nkxw9grhw4jca6nsf38lhb2m-xorg-server-1.20.8/share/X11/xorg.conf.d"
2020-05-17 15:43:22,588 Warning: failed to create socket directory '/run/xpra'
2020-05-17 15:43:22,588  [Errno 13] Permission denied: '/run/xpra'
2020-05-17 15:43:22,589 created unix domain socket '/run/user/1000/xpra/nixos-100'
2020-05-17 15:43:22,589 cannot create group socket '/run/xpra/nixos-100'
2020-05-17 15:43:22,589  [Errno 2] No such file or directory
2020-05-17 15:43:22,589  /run/xpra does not exist
2020-05-17 15:43:22,641 pointer device emulation using XTest
Gtk-Message: 15:43:22.663: Failed to load module "appmenu-gtk-module"
2020-05-17 15:43:22,677 serving html content from '/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/share/xpra/www'
2020-05-17 15:43:22,951 OpenGL is supported on display ':100'
2020-05-17 15:43:22,970 Warning: failed to load the mdns publisher
2020-05-17 15:43:22,970  No module named 'avahi'
2020-05-17 15:43:22,970  either install the 'python-avahi' module
2020-05-17 15:43:22,970  or use the 'mdns=no' option
2020-05-17 15:43:22,978 D-Bus notification forwarding is available
2020-05-17 15:43:22,986 pulseaudio server started with pid 28805
2020-05-17 15:43:22,987  private server socket path:
2020-05-17 15:43:22,987  '/run/user/1000/xpra/pulse-100/pulse/native'
W: [pulseaudio] pid.c: Stale PID file, overwriting.
E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
E: [pulseaudio] module.c: Failed to open module "module-x11-publish".
2020-05-17 15:43:23,179 GStreamer version 1.16.2 for Python 3.7.7 64-bit

(Xpra:28768): Gtk-CRITICAL **: 15:43:23.193: gtk_widget_realize: assertion 'widget->priv->anchored || GTK_IS_INVISIBLE (widget)' failed
2020-05-17 15:43:23,240 Warning: webcam forwarding is disabled
2020-05-17 15:43:23,240  the virtual video directory '/sys/devices/virtual/video4linux' was not found
2020-05-17 15:43:23,240  make sure that the 'v4l2loopback' kernel module is installed and loaded
2020-05-17 15:43:23,240 found 0 virtual video devices for webcam forwarding
2020-05-17 15:43:23,247 Error: lpinfo command failed to run
2020-05-17 15:43:23,247  [Errno 2] No such file or directory: '/usr/sbin/lpinfo': '/usr/sbin/lpinfo'
2020-05-17 15:43:23,247  command used: '/usr/sbin/lpinfo --make-and-model Generic PDF Printer -m'
2020-05-17 15:43:23,325 xpra is ready.
2020-05-17 15:43:23,325 xpra GTK3 X11 version 3.0.9-r26127 64-bit
2020-05-17 15:43:23,331 printer forwarding enabled using postscript
2020-05-17 15:43:23,332 Warning: cannot watch for application menu changes without pyinotify:
2020-05-17 15:43:23,332  No module named 'pyinotify'
2020-05-17 15:43:23,346  uid=1000 (mjlbach), gid=100 (users)
2020-05-17 15:43:23,346  running with pid 28768 on Linux
2020-05-17 15:43:23,347 Error during threaded setup of <class 'xpra.server.mixins.child_command_server.ChildCommandServer'>
Traceback (most recent call last):
  File "/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/lib/python3.7/site-packages/xpra/server/server_base.py", line 170, in threaded_init
    c.threaded_setup(self)
  File "/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/lib/python3.7/site-packages/xpra/server/mixins/child_command_server.py", line 92, in threaded_setup
    load_xdg_menu_data()
  File "/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/lib/python3.7/site-packages/xpra/platform/xposix/xdg_helper.py", line 237, in load_xdg_menu_data
    xdg_menu_data = do_load_xdg_menu_data()
  File "/nix/store/2zshinhs3iy6fh7bn4nib2xq32arr0bn-xpra-3.0.9/lib/python3.7/site-packages/xpra/platform/xposix/xdg_helper.py", line 268, in do_load_xdg_menu_data
    menu = parse()
  File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 1128, in parse
    return XMLMenuBuilder(debug).parse(filename)
  File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 637, in parse
    self.post_parse(menu)
  File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 983, in post_parse
    self.post_parse(submenu)
  File "/nix/store/xqhbn34zxm7z27qpsfjk7y57kjqs9b3d-python3.7-pyxdg-0.26/lib/python3.7/site-packages/xdg/Menu.py", line 997, in post_parse
    elif menuentry.Type == MenuEntry.TYPE_SYSTEM:
AttributeError: 'MenuEntry' object has no attribute 'Type'
2020-05-17 15:43:23,347  connected to X11 display :100 with 24 bit colors
2020-05-17 15:43:23,393 15.5GB of system memory
2020-05-17 15:43:58,885 New unix-domain connection received
2020-05-17 15:43:58,885  on '/run/user/1000/xpra/nixos-100'
2020-05-17 15:43:58,887 Handshake complete; enabling connection
2020-05-17 15:43:58,898  mmap is enabled using 256MB area in /run/user/1000/xpra/xpra.fga6sfjs.mmap
2020-05-17 15:43:58,899 Python/GTK3 Linux x11 client version 3.0.9-r26127 64-bit
2020-05-17 15:43:58,899  connected from 'nixos' as 'mjlbach'
2020-05-17 15:43:58,956 setting key repeat rate from client: 600ms delay / 40ms interval
2020-05-17 15:43:58,956 setting keymap:
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
Errors from xkbcomp are not fatal to the X server
2020-05-17 15:43:58,969 setting keyboard layout to 'us'
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Unsupported high keycode 372 for name <I372> ignored
>                   X11 cannot support keycodes above 255.
>                   This warning only shows for the first high keycode.
Errors from xkbcomp are not fatal to the X server
2020-05-17 15:43:59,000  client root window size is 2560x1440 with 1 display:
2020-05-17 15:43:59,000   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24
2020-05-17 15:43:59,000     DEL DP-0 (598x336 mm - DPI: 108x108)
2020-05-17 15:43:59,023 server virtual display now set to 2560x1440
2020-05-17 15:43:59,037 Error: processing new connection from Protocol(unix-domain socket:/run/user/1000/xpra/nixos-100):
2020-05-17 15:43:59,037  'MenuEntry' object has no attribute 'Type'
2020-05-17 15:43:59,037 Disconnecting client /run/user/1000/xpra/nixos-100:
2020-05-17 15:43:59,037  server error (error accepting new connection)
2020-05-17 15:43:59,038 xpra client 1 disconnected.
2020-05-17 15:43:59,047 DPI set to 108 x 107
2020-05-17 15:43:59,830 New unix-domain connection received
2020-05-17 15:43:59,830  on '/run/user/1000/xpra/nixos-100'
2020-05-17 15:44:04,951 New unix-domain connection received
2020-05-17 15:44:04,951  on '/run/user/1000/xpra/nixos-100'
2020-05-17 15:44:04,953 Handshake complete; enabling connection
2020-05-17 15:44:04,954  mmap is enabled using 256MB area in /run/user/1000/xpra/xpra.1q2id418.mmap
2020-05-17 15:44:04,955 Python/GTK3 Linux x11 client version 3.0.9-r26127 64-bit
2020-05-17 15:44:04,955  connected from 'nixos' as 'mjlbach'
2020-05-17 15:44:04,959 setting key repeat rate from client: 600ms delay / 40ms interval
2020-05-17 15:44:04,960 keyboard mapping already configured (skipped)
2020-05-17 15:44:04,960  client root window size is 2560x1440 with 1 display:
2020-05-17 15:44:04,960   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24
2020-05-17 15:44:04,960     DEL DP-0 (598x336 mm - DPI: 108x108)
2020-05-17 15:44:04,961 best resolution matching 2560x1440 is unchanged: 2560x1440
2020-05-17 15:44:04,974 Error: processing new connection from Protocol(unix-domain socket:/run/user/1000/xpra/nixos-100):
2020-05-17 15:44:04,974  'MenuEntry' object has no attribute 'Type'
2020-05-17 15:44:04,974 Disconnecting client /run/user/1000/xpra/nixos-100:
2020-05-17 15:44:04,974  server error (error accepting new connection)
2020-05-17 15:44:04,975 xpra client 2 disconnected.
2020-05-17 15:44:05,895 New unix-domain connection received
2020-05-17 15:44:05,895  on '/run/user/1000/xpra/nixos-100'
```
Client logs
```
❯ DISPLAY=:0 xpra attach :100
2020-05-17 15:50:52,019 Xpra GTK3 X11 client version 3.0.9-r26127 64-bit
2020-05-17 15:50:52,036  running on Linux
2020-05-17 15:50:52,037  window manager is 'KWin'
2020-05-17 15:50:52,379 GStreamer version 1.16.2 for Python 3.7.7 64-bit
2020-05-17 15:50:52,401 Warning: failed to load the GTK3 notification class
2020-05-17 15:50:52,401  Namespace Notify not available
2020-05-17 15:50:52,459 No OpenGL_accelerate module loaded: No module named 'OpenGL_accelerate'
Gtk-Message: 15:50:52.640: Failed to load module "appmenu-gtk-module"
2020-05-17 15:50:52,693 OpenGL enabled with GeForce GTX 1070/PCIe/SSE2
2020-05-17 15:50:52,707  keyboard settings: rules=evdev, model=pc104, layout=us
2020-05-17 15:50:52,719  desktop size is 2560x1440 with 1 screen:
2020-05-17 15:50:52,719   :0.0 (602x342 mm - DPI: 108x106) workarea: 2560x1331 at 0x24
2020-05-17 15:50:52,719     DEL DP-0 (598x336 mm - DPI: 108x108)
2020-05-17 15:50:52,801 Error: cannot watch for video device changes without pyinotify:
2020-05-17 15:50:52,801  No module named 'pyinotify'
2020-05-17 15:50:52,835 enabled fast mmap transfers using 256MB shared memory area
2020-05-17 15:50:52,836 enabled remote logging
2020-05-17 15:50:52,836 Xpra GTK3 X11 server version 3.0.9-r26127 64-bit
2020-05-17 15:50:52,837  running on Linux
2020-05-17 15:50:52,842 Error processing handshake callback <function get_client_app.<locals>.handshake_complete at 0x7f802ea699e0>
Traceback (most recent call last):
  File "/nix/store/s2k9giisljpfjn8jl2pwsah78lcv4860-xpra-3.0.9/lib/python3.7/site-packages/xpra/client/ui_client_base.py", line 476, in handshake_complete
    cb(*args)
  File "/nix/store/s2k9giisljpfjn8jl2pwsah78lcv4860-xpra-3.0.9/lib/python3.7/site-packages/xpra/scripts/main.py", line 1632, in handshake_complete
    log.info("Attached to %s", conn.target)
AttributeError: 'NoneType' object has no attribute 'target'
2020-05-17 15:50:52,946 server does not support xi input devices
2020-05-17 15:50:52,946  server uses: xtest
2020-05-17 15:50:53,038 sound output found 2 audio output devices:
2020-05-17 15:50:53,038 sound output  * Built-in Audio Analog Stereo
2020-05-17 15:50:53,039 sound output    alsa_output.pci-0000_00_1f.3.analog-stereo
2020-05-17 15:50:53,039 sound output  * GP104 High Definition Audio Controller Digital Stereo (HDMI 2)
2020-05-17 15:50:53,039 sound output    alsa_output.pci-0000_01_00.1.hdmi-stereo-extra1
2020-05-17 15:50:53,039 sound output  to select a specific one,
2020-05-17 15:50:53,039 sound output  use the environment variable 'XPRA_PULSE_SINK_DEVICE_NAME'
2020-05-17 15:50:53,039 sound output using default pulseaudio device
2020-05-17 15:50:53,829 Error: cannot access the list of printers
2020-05-17 15:50:53,829  failed to connect to server
2020-05-17 15:50:54,851 Warning: server connection failure:
2020-05-17 15:50:54,851  server error
2020-05-17 15:50:54,851  error accepting new connection
```
**Expected behavior**
A clear and concise description of what you expected to happen.

Xpra behavior matches other DEs.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88035
