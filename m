From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Sun, 17 Apr 2016 17:19:09 +0000
Message-ID: <14778.patch.5bad72d84bb7@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778/commits/5bad72d84bb7de72c7772ac478716372029e75dc
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/activation-script.nix   |  5 ++++-
 nixos/modules/system/boot/stage-2-init.sh     | 10 +++++++++
 nixos/modules/system/boot/stage-2.nix         |  1 +
 nixos/modules/system/boot/tmp.nix             | 21 +++++++++----------
 4 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 9d61d64f7553..c1695a31b223 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -158,8 +158,11 @@ in
         ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devSize}" none /dev
         ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.devShmSize}" none /dev/shm
         ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.runSize}" none /run
+      '' + optionalString config.boot.tmpOnTmpfs ''
+        if [ mountpoint -q /tmp ]; then
+          ${pkgs.utillinux}/bin/mount -o "remount,size=${config.boot.tmpFsSize}" none /tmp
+        fi
       '';
-
   };
 
 }
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 1b5b22c2005a..739ffdbaac7a 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -91,6 +91,12 @@ if ! mountpoint -q /dev/shm; then
 fi
 mkdir -m 0755 -p /dev/pts
 [ -e /proc/bus/usb ] && mount -t usbfs usbfs /proc/bus/usb # UML doesn't have USB by default
+
+# Clean tmp directory, if requested
+if [ -n "@cleanTmpDir@" ]; then
+    rm -rf /tmp
+fi
+
 mkdir -m 01777 -p /tmp
 mkdir -m 0755 -p /var /var/log /var/lib /var/db
 mkdir -m 0755 -p /nix/var
@@ -109,6 +115,10 @@ rm -f /etc/{group,passwd,shadow}.lock
 # Also get rid of temporary GC roots.
 rm -rf /nix/var/nix/gcroots/tmp /nix/var/nix/temproots
 
+# Create a tmpfs on /tmp, if tmpOnTmpfs is enabled
+if [ -n "@tmpOnTmpfs@" ]; then
+    mount -t tmpfs -o "mode=1777,strictatime,size=@tmpFsSize@" tmpfs /tmp
+fi
 
 # Create a tmpfs on /run to hold runtime state for programs such as
 # udev (if stage 1 hasn't already done so).
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index b67f42a017e6..03d383df2132 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -20,6 +20,7 @@ let
     src = ./stage-2-init.sh;
     shellDebug = "${pkgs.bashInteractive}/bin/bash";
     isExecutable = true;
+    inherit (config.boot) cleanTmpDir tmpOnTmpfs tmpFsSize;
     inherit (config.boot) devShmSize runSize;
     inherit (config.nix) readOnlyStore;
     inherit (config.networking) useHostResolvConf;
diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 5bf5e2eb2ec5..07fbef5f3dd4 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -24,16 +24,15 @@ with lib;
       '';
     };
 
+    boot.tmpFsSize = mkOption {
+        default = "90%";
+        example = "256m";
+        type = types.str;
+        description = ''
+          Size limit for the <filename>/tmp</filename> tmpfs. Look at mount(8), tmpfs size option,
+          for the accepted syntax.
+        '';
+    };
   };
 
-  ###### implementation
-
-  config = {
-
-    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
-
-    systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
-
-  };
-
-}
\ No newline at end of file
+}
