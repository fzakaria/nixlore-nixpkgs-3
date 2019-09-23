From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt-config-monitor is not working
Date: Mon, 23 Sep 2019 18:58:10 +0000
Message-ID: <69315.c534236707@nixpkgs.nixlore.dev>
In-Reply-To: <69315@nixpkgs.nixlore.dev>
References: <69315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69315#issuecomment-534236707
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion at https://github.com/lxqt/lxqt/wiki/ConfigLaunch#fixing-crashes-for-apps-using-dbus-daemon-common-when-using-lxqt-config-monitor, I have tested and it worked with the following changes to the LXQt DE service module:
``` patch
From 244d92eefc6be6560dfd9df554e9ae6427919951 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
Date: Mon, 23 Sep 2019 11:45:59 -0300
Subject: [PATCH] nixos/lxqt: fix lxqt-config-monitor

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index bf53082b267..2e6293be0fc 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -44,6 +44,15 @@ in
         #
         export XDG_CONFIG_DIRS=$XDG_CONFIG_DIRS''${XDG_CONFIG_DIRS:+:}${config.system.path}/share
 
+        # https://github.com/lxqt/lxqt/wiki/ConfigLaunch#fixing-crashes-for-apps-using-dbus-daemon-common-when-using-lxqt-config-monitor
+        if [ -d ${pkgs.systemd}/share/factory/etc/X11/xinit/xinitrc.d ] ; then
+          for f in ${pkgs.systemd}/share/factory/etc/X11/xinit/xinitrc.d/?*.sh ; do
+            echo "LXQT FIX: $f"
+            [ -x "$f" ] && . "$f"
+          done
+          unset f
+        fi
+
         exec ${pkgs.lxqt.lxqt-session}/bin/startlxqt
       '';
     };
-- 
2.23.0
```
There one can read:

> On some systems (like the default ArchLinux install), dbus-daemon is started as a systemd service before the xserver thus it has no $DISPLAY variable set in it's environment, leding to crashes.

Maybe someone more knowledgeable than me on systemd and x sessions could take a look at this.
