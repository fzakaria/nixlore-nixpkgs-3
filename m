From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM logs to /var/log rather than journal
Date: Mon, 29 May 2017 12:49:40 +0000
Message-ID: <26172.c304653735@nixpkgs.nixlore.dev>
In-Reply-To: <26172@nixpkgs.nixlore.dev>
References: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172#issuecomment-304653735
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ain't pretty but hey it works :smile:
```diff
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 256bfb9ce3..57a6de5e3c 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -19,11 +19,11 @@ let
 
       display=$(echo "$@" | xargs -n 1 | grep -P ^:\\d\$ | head -n 1 | sed s/^://)
       if [ -z "$display" ]
-      then additionalArgs=":0 -logfile /var/log/X.0.log"
-      else additionalArgs="-logfile /var/log/X.$display.log"
+      then additionalArgs=":0 -logfile /dev/null"
+      else additionalArgs="-logfile /dev/null"
       fi
 
-      exec ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} $additionalArgs "$@"
+      exec systemd-cat ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} $additionalArgs "$@"
     '';
 
   usersConf = writeText "users.conf"
@@ -195,7 +195,7 @@ in
       # lightdm relaunches itself via just `lightdm`, so needs to be on the PATH
       execCmd = ''
         export PATH=${lightdm}/sbin:$PATH
-        exec ${lightdm}/sbin/lightdm --log-dir=/var/log --run-dir=/run
+        exec ${lightdm}/sbin/lightdm --log-dir=/var/log --run-dir=/run --debug
       '';
     };
```
```
$ journalctl -u display-manager
May 29 13:46:50 laptop X[1176]: X.Org X Server 1.19.3
May 29 13:46:50 laptop X[1176]: Release Date: 2017-03-15
May 29 13:46:50 laptop X[1176]: X Protocol Version 11, Revision 0
May 29 13:46:50 laptop X[1176]: Build Operating System: Linux 4.4.45 x86_64
May 29 13:46:50 laptop X[1176]: Current Operating System: Linux laptop 4.11.2 #1-NixOS SMP Sat May 20 12:50:04 UTC 2017 x86_64
May 29 13:46:50 laptop X[1176]: Kernel command line: BOOT_IMAGE=(lvm/vg-nixos--root)/nix/store/m1wqc9rnhkradhqf40z8b747a8b12xgc-linux-4.11.2/bzImage systemConfig=/nix/store/29ws2dpqlp0n2iizknnjqzfm4vrs7nhp-nixos-system-laptop-17.09.git.8f43
May 29 13:46:50 laptop X[1176]: Build Date: 11 May 2017  12:22:22AM
May 29 13:46:50 laptop X[1176]:  
May 29 13:46:50 laptop X[1176]: Current version of pixman: 0.34.0
May 29 13:46:50 laptop X[1176]:         Before reporting problems, check http://wiki.x.org
May 29 13:46:50 laptop X[1176]:         to make sure that you have the latest version.
May 29 13:46:50 laptop X[1176]: Markers: (--) probed, (**) from config file, (==) default setting,
May 29 13:46:50 laptop X[1176]:         (++) from command line, (!!) notice, (II) informational,
May 29 13:46:50 laptop X[1176]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
May 29 13:46:50 laptop X[1176]: (++) Log file: "/dev/null", Time: Mon May 29 13:46:50 2017
May 29 13:46:50 laptop X[1176]: (++) Using config file: "/nix/store/q4l7na13mz5gbplrsyzy607kcb18fa8w-xserver.conf"
May 29 13:46:50 laptop X[1176]: (==) Using config directory: "/etc/X11/xorg.conf.d"
May 29 13:46:50 laptop X[1176]: (==) Using system config directory "/nix/store/1xwbymcx0kcrbcbw32rh7mjphg6qic5x-xorg-server-1.19.3/share/X11/xorg.conf.d"
May 29 13:46:50 laptop X[1176]: (==) ServerLayout "Layout[all]"
May 29 13:46:50 laptop X[1176]: (**) |-->Screen "Screen-intel[0]" (0)
May 29 13:46:50 laptop X[1176]: (**) |   |-->Monitor "<default monitor>"
May 29 13:46:50 laptop X[1176]: (**) |   |-->Device "Device-intel[0]"
May 29 13:46:50 laptop X[1176]: (==) No monitor specified for screen "Screen-intel[0]".
May 29 13:46:50 laptop X[1176]:         Using a default monitor configuration.                                                                                                                                                                 
May 29 13:46:50 laptop X[1176]: (**) Option "DontZap" "on"                                                                                                                                                                                     
May 29 13:46:50 laptop X[1176]: (**) Option "AllowMouseOpenFail" "on"
May 29 13:46:50 laptop X[1176]: (==) Automatically adding devices
May 29 13:46:50 laptop X[1176]: (==) Automatically enabling devices
May 29 13:46:50 laptop X[1176]: (==) Automatically adding GPU devices
May 29 13:46:50 laptop X[1176]: (==) Max clients allowed: 256, resource mask: 0x1fffff
```
