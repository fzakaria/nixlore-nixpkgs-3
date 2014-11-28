From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd: place system-sleep hooks under /etc/systemd/system-sleep
Date: Fri, 28 Nov 2014 01:56:22 +0000
Message-ID: <5162.patch.65cb598ac67c@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162/commits/65cb598ac67cc60ded6ae8feb18952cb5c25548f
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/upower.nix    | 13 +++-------
 nixos/modules/system/boot/systemd.nix         | 25 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  9 ++++++-
 .../systemd/no-install-system-sleep-dir.patch | 11 ++++++++
 4 files changed, 47 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/systemd/no-install-system-sleep-dir.patch

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 0b6a101efa0b..c7f4f0360f36 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -63,15 +63,8 @@ in
         mkdir -m 0755 -p /var/lib/upower
       '';
 
-    # The upower daemon seems to get stuck after doing a suspend
-    # (i.e. subsequent suspend requests will say "Sleep has already
-    # been requested and is pending").  So as a workaround, restart
-    # the daemon.
-    powerManagement.resumeCommands =
-      ''
-        ${config.systemd.package}/bin/systemctl try-restart upower
-      '';
-
+    systemd.sleepHooks = [
+      "${pkgs.upower}/lib/systemd/system-sleep/system-sleep/notify-upower.sh"
+    ];
   };
-
 }
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8a86149a9e12..a5f6fb3bd09e 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -473,6 +473,19 @@ let
       ''}
     ''; # */
 
+  linkSleepHooks = sleepHooks:
+    pkgs.runCommand "systemd-suspend-sleep-hooks" { preferLocalBuild = true; } ''
+      mkdir -p $out
+      ${concatMapStrings (p: ''
+        if [ -d ${p} ]; then
+          for f in ${p}/bin/* ; do
+            ln -sfn $f $out/
+          done
+        else
+          ln -sfn ${p} $out/
+        fi
+      '') sleepHooks}
+    '';
 in
 
 {
@@ -587,6 +600,16 @@ in
       '';
     };
 
+    systemd.sleepHooks = mkOption {
+      default = [];
+      type = types.listOf types.path;
+      description = ''
+        Executables to place under /etc/systemd/system-sleep. Can be a path
+        to an executable or a path to a directory containing executables under
+        bin. See man systemd-suspend.service.
+      '';
+    };
+
     services.journald.console = mkOption {
       default = "";
       type = types.str;
@@ -711,6 +734,8 @@ in
 
     environment.systemPackages = [ systemd ];
 
+    environment.etc."systemd/system-sleep".source = linkSleepHooks cfg.sleepHooks;
+
     environment.etc."systemd/system".source =
       generateUnits "system" cfg.units upstreamSystemUnits upstreamSystemWants;
 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 2df23cf0e16e..39ff36ba2b29 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
       # Fixes systemd-journald so that it does not get killed
       # by systemd-journal-flush starting too quickly
       ./systemd-journald-type-notify.patch
+      # removes the system sleep directory from install directories. NixOS handles creating the
+      # directory.
+      ./no-install-system-sleep-dir.patch
     ];
 
   buildInputs =
@@ -112,13 +115,17 @@ stdenv.mkDerivation rec {
   # 1e1954f53386cb773e2a152748dd31c4d36aa2d8) because using /var is
   # forbidden in early boot, but in NixOS the initrd guarantees that
   # /var is mounted.
-  makeFlags = "hwdb_bin=/var/lib/udev/hwdb.bin";
+  makeFlags =
+    [ "hwdb_bin=/var/lib/udev/hwdb.bin"
+      "systemsleepdir=/etc/systemd/system-sleep"
+    ];
 
   installFlags =
     [ "localstatedir=$(TMPDIR)/var"
       "sysconfdir=$(out)/etc"
       "sysvinitdir=$(TMPDIR)/etc/init.d"
       "pamconfdir=$(out)/etc/pam.d"
+      "systemsleepdir=/etc/systemd/system-sleep"
     ];
 
   postInstall =
diff --git a/pkgs/os-specific/linux/systemd/no-install-system-sleep-dir.patch b/pkgs/os-specific/linux/systemd/no-install-system-sleep-dir.patch
new file mode 100644
index 000000000000..2bf9e67de5fd
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/no-install-system-sleep-dir.patch
@@ -0,0 +1,11 @@
+diff -ru systemd-212-orig/Makefile.am systemd-212/Makefile.am
+--- systemd-212-orig/Makefile.am	2014-05-18 22:54:57.743555394 -0700
++++ systemd-212/Makefile.am	2014-05-18 22:59:25.302463456 -0700
+@@ -4980,7 +4980,6 @@
+ 	$(prefix)/lib/kernel/install.d \
+ 	$(sysconfdir)/kernel/install.d \
+ 	$(systemshutdowndir) \
+-	$(systemsleepdir) \
+ 	$(systemgeneratordir) \
+ 	$(usergeneratordir) \
+ 	\
