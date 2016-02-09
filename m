From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox/unfree ATI drivers: Segementation fault
Date: Tue, 09 Feb 2016 15:20:28 +0000
Message-ID: <12893.c181911730@nixpkgs.nixlore.dev>
In-Reply-To: <12893@nixpkgs.nixlore.dev>
References: <12893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12893#issuecomment-181911730
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ollie@nixos-desktop:~/nixpkgs]$ gdb /nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6/opt/dropbox/dropbox
GNU gdb (GDB) 7.10
Copyright (C) 2015 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.  Type "show copying"
and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
<http://www.gnu.org/software/gdb/documentation/>.
For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6/opt/dropbox/dropbox...(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6/opt/dropbox/dropbox 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libthread_db.so.1".
[New Thread 0x7fffe6f53700 (LWP 21371)]
[New Thread 0x7fffe650e700 (LWP 21372)]
[New Thread 0x7fffe5d0d700 (LWP 21377)]
warning: File "/nix/store/5idnvskkm4hky2fj335xfbqpfim3g9pd-gcc-4.9.3/lib/libstdc++.so.6.0.20-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/5idnvskkm4hky2fj335xfbqpfim3g9pd-gcc-4.9.3/lib/libstdc++.so.6.0.20-gdb.py
line to your configuration file "/home/ollie/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/ollie/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
[New Thread 0x7fffc9f25700 (LWP 21378)]
[New Thread 0x7fffc8b92700 (LWP 21379)]
[New Thread 0x7fffc3fff700 (LWP 21380)]

Program received signal SIGSEGV, Segmentation fault.
0x00007fffd3cbad21 in require_socket () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
(gdb) bt
#0  0x00007fffd3cbad21 in require_socket () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
#1  0x00007fffd3cbb569 in _XFlush () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
#2  0x00007fffd3cbdf35 in _XGetRequest () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
#3  0x00007fffd3cb1c4d in XQueryExtension () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
#4  0x00007fffd3ca5ff2 in XInitExtension () from /nix/store/p73fhs21mai1akmk4z6y3ax6kpv4zmy5-libX11-1.6.3/lib/libX11.so.6
#5  0x00007fffd3fc3b1f in XextAddDisplay () from /run/opengl-driver/lib/libXext.so.6
#6  0x00007fffd446cbd2 in ?? () from /run/opengl-driver/lib/libGL.so.1
#7  0x00007fffc2ffa0b4 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#8  0x00007fffc3004f40 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#9  0x00007fffc304503f in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#10 0x00007fffc304b495 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#11 0x00007fffc304b5bb in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#12 0x00007fffc3059223 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#13 0x00007fffc25dd0b5 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#14 0x00007fffc2582427 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#15 0x00007fffc2582607 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#16 0x00007fffc12c4969 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#17 0x00007fffc217fd25 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#18 0x00007fffc217fd70 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#19 0x00007fffc219093c in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#20 0x00007fffc2190eb6 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#21 0x00007fffc3005a4a in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#22 0x00007fffc3000057 in ?? () from /run/opengl-driver/lib/dri/fglrx_dri.so
#23 0x00007fffd44465de in ?? () from /run/opengl-driver/lib/libGL.so.1
#24 0x00007fffd443f30e in glXGetFBConfigs () from /run/opengl-driver/lib/libGL.so.1
#25 0x00007fffd443ff8a in ?? () from /run/opengl-driver/lib/libGL.so.1
#26 0x00007fffd44401e9 in glXChooseFBConfigSGIX () from /run/opengl-driver/lib/libGL.so.1
#27 0x00007fffcdf009df in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/qt5/plugins/platforms/libqxcb.so
#28 0x00007fffcdf00bca in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/qt5/plugins/platforms/libqxcb.so
#29 0x00007fffcdee892d in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/qt5/plugins/platforms/libqxcb.so
#30 0x00007fffcded76a1 in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/qt5/plugins/platforms/libqxcb.so
#31 0x00007fffd46e9fbe in QWindowPrivate::create(bool) () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Gui.so.5
#32 0x00007fffd4d022f8 in QWidgetPrivate::create_sys(unsigned long long, bool, bool) () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#33 0x00007fffd4d01745 in QWidget::create(unsigned long long, bool, bool) () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#34 0x00007fffd5026784 in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#35 0x00007fffd50269d7 in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#36 0x00007fffd5026ec0 in ?? () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#37 0x00007fffd5008f67 in QSystemTrayIcon::setVisible(bool) () from /nix/store/pxcbs3f02dp1yifmqjzw767dxvmxdq5x-qtbase-5.4.2/lib/libQt5Widgets.so.5
#38 0x00007fffd54d5851 in ?? () from /nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6/opt/dropbox/PyQt5.QtWidgets.so
#39 0x00000000004b6d71 in PyEval_EvalFrameEx ()
#40 0x00000000004b7698 in PyEval_EvalCodeEx ()
#41 0x0000000000606990 in ?? ()
#42 0x00000000005d177a in PyObject_Call ()
#43 0x00000000005e15c5 in ?? ()
#44 0x00000000005d177a in PyObject_Call ()
#45 0x0000000000485eaf in ?? ()
#46 0x00000000004837aa in ?? ()
#47 0x00000000005d177a in PyObject_Call ()
#48 0x00000000004b3472 in PyEval_EvalFrameEx ()
#49 0x00000000004b7698 in PyEval_EvalCodeEx ()
#50 0x0000000000606a5f in ?? ()
#51 0x00000000005d177a in PyObject_Call ()
#52 0x00000000004b3991 in PyEval_EvalFrameEx ()
#53 0x00000000004b7698 in PyEval_EvalCodeEx ()
#54 0x00000000004b5549 in PyEval_EvalFrameEx ()
#55 0x00000000004b7698 in PyEval_EvalCodeEx ()
#56 0x0000000000606a5f in ?? ()
#57 0x00000000005d177a in PyObject_Call ()
#58 0x00007fffeeafd971 in ?? () from /nix/store/5wrhzzzjvjjwwqfcbl2b0a7ysylrbjza-dropbox-3.12.6/opt/dropbox/_functools.so
#59 0x00000000005d177a in PyObject_Call ()
#60 0x00000000004b3991 in PyEval_EvalFrameEx ()
#61 0x00000000004b7698 in PyEval_EvalCodeEx ()
#62 0x0000000000606a5f in ?? ()
```
Looks like it could be my GL drivers...
