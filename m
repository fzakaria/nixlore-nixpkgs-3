From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch restarted X server
Date: Wed, 09 May 2018 12:18:32 +0000
Message-ID: <40218.c387719977@nixpkgs.nixlore.dev>
In-Reply-To: <40218@nixpkgs.nixlore.dev>
References: <40218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40218#issuecomment-387719977
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


# journalctl -u display-manager.service

here is the part where the restart takes place...


```
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         3020350056502100001e000000fd0023
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         781e5311000a202020202020000000fc
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         003237373047340a2020202020200159
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         020327f14b101f051404130312021101
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         230907078301000065030c001000681a
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         000001012378008c0ad08a20e02d1010
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         3e96005650210000188c0ad090204031
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         200c405500565021000018011d007251
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         d01e206e28550056502100001eab22a0
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         a050841a303020360056502100001a00
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0):         00000000000000000000000000000047
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Printing probed modes for output HDMI3
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz eP)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080"x59.9  148.35  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.4 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080i"x60.0   74.25  1920 2008 2052 2200  1080 1084 1094 1125 interlace +hsync +vsync (33.8 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080i"x50.0   74.25  1920 2448 2492 2640  1080 1084 1094 1125 interlace +hsync +vsync (28.1 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1920x1080i"x59.9   74.18  1920 2008 2052 2200  1080 1084 1094 1125 interlace +hsync +vsync (33.7 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1280x1024"x75.0  135.00  1280 1296 1440 1688  1024 1025 1028 1066 +hsync +vsync (80.0 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1440x900"x59.9   88.75  1440 1488 1520 1600  900 903 909 926 +hsync -vsync (55.5 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1280x720"x60.0   74.25  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1280x720"x50.0   74.25  1280 1720 1760 1980  720 725 730 750 +hsync +vsync (37.5 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1280x720"x59.9   74.18  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1024x768"x120.0  115.50  1024 1072 1104 1184  768 771 775 813 +hsync -vsync (97.6 kHz e)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1024x768"x100.0  113.27  1024 1096 1208 1392  768 769 772 814 -hsync +vsync (81.4 kHz)
Apr 12 17:50:16 lenovo-t530 display-manager[3026]: (II) intel(0): Modeline "1024x768"x75.0   78.75  1024 1040 1136 1312  768 769 772 800 +hsync +vsync (60.0 kHz e)
Mai 08 19:29:00 lenovo-t530 systemd[1]: Stopping X11 Server...
Mai 08 19:29:33 lenovo-t530 systemd[1]: Starting X11 Server...
Mai 08 19:29:33 lenovo-t530 systemd[1]: Started X11 Server.
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "xterm+i3" - xterm+i3
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "xterm" - xterm
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "none+i3" - none+i3
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "xterm+i3" - xterm+i3
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "xterm" - xterm
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4clqqwqnnwiin3ggkmfgsdlyc90w8p6d-xsession "none+i3" - none+i3
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: /nix/store/4zqp44mppbk0y6msl1ap4hsgk2p6f04s-xauth-1.0.10/bin/xauth:  file /var/run/slim.auth does not exist
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: slim: waiting for X server to begin accepting connections
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: X.Org X Server 1.19.6
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: Release Date: 2017-12-20
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: X Protocol Version 11, Revision 0
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: Build Operating System: Linux 4.9.56 x86_64
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: Current Operating System: Linux lenovo-t530 4.14.29 #1-NixOS SMP Wed Mar 21 11:06:45 UTC 2018 x86_64
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: Kernel command line: BOOT_IMAGE=(hd0,msdos1)//kernels/ag7kn4vxlqi9i53r8bmifgfkvb0k8srr-linux-4.14.29-bzImage systemConfig=/nix/store/bias92lpl2bpzr3cknnnbya5ikl8q5lj-nixos-system-lenovo-t530-18.09.ea145b6-nixcloud_91a10>
Mai 08 19:29:33 lenovo-t530 display-manager[16488]: Build Date: 09 April 2018  10:15:01AM
```
