From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/80] Add systemd changes
Date: Thu, 23 May 2019 20:54:16 +0000
Message-ID: <61972.patch.f45861e10bd8@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/f45861e10bd8486069d369fd662dafda02db3577
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 67 ++++++++++++++++-----------
 1 file changed, 40 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a1412bc32904..7e027a347c61 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -63,7 +63,6 @@ let
       "systemd-logind.service"
       "autovt@.service"
       "systemd-user-sessions.service"
-      "dbus-org.freedesktop.machine1.service"
       "user@.service"
       "user-runtime-dir@.service"
 
@@ -80,10 +79,6 @@ let
       "systemd-initctl.socket"
       "systemd-initctl.service"
 
-      # Kernel module loading.
-      "systemd-modules-load.service"
-      "kmod-static-nodes.service"
-
       # Filesystems.
       "systemd-fsck@.service"
       "systemd-fsck-root.service"
@@ -101,17 +96,10 @@ let
 
       # Maintaining state across reboots.
       "systemd-random-seed.service"
-      "systemd-backlight@.service"
-      "systemd-rfkill.service"
-      "systemd-rfkill.socket"
 
       # Hibernate / suspend.
-      "hibernate.target"
       "suspend.target"
       "sleep.target"
-      "hybrid-sleep.target"
-      "systemd-hibernate.service"
-      "systemd-hybrid-sleep.service"
       "systemd-suspend.service"
 
       # Reboot stuff.
@@ -126,7 +114,6 @@ let
       "final.target"
       "kexec.target"
       "systemd-kexec.service"
-      "systemd-update-utmp.service"
 
       # Password entry.
       "systemd-ask-password-console.path"
@@ -134,20 +121,6 @@ let
       "systemd-ask-password-wall.path"
       "systemd-ask-password-wall.service"
 
-      # Slices / containers.
-      "slices.target"
-      "user.slice"
-      "machine.slice"
-      "machines.target"
-      "systemd-machined.service"
-      "systemd-nspawn@.service"
-
-      # Temporary file creation / cleanup.
-      "systemd-tmpfiles-clean.service"
-      "systemd-tmpfiles-clean.timer"
-      "systemd-tmpfiles-setup.service"
-      "systemd-tmpfiles-setup-dev.service"
-
       # Misc.
       "systemd-sysctl.service"
       "dbus-org.freedesktop.timedate1.service"
@@ -162,6 +135,38 @@ let
     ] ++ optionals config.services.journald.enableHttpGateway [
       "systemd-journal-gatewayd.socket"
       "systemd-journal-gatewayd.service"
+    ] ++ optionals (!config.systemd.minimal) [
+      "dbus-org.freedesktop.machine1.service"
+      # Slices / containers.
+      "slices.target"
+      "user.slice"
+      "machine.slice"
+      "machines.target"
+      "systemd-machined.service"
+      "systemd-nspawn@.service"
+
+      # Kernel module loading.
+      "kmod-static-nodes.service"
+      "systemd-modules-load.service"
+
+      # Maintaining state across reboots
+      "systemd-backlight@.service"
+      "systemd-rfkill.service"
+      "systemd-rfkill.socket"
+
+      "hibernate.target"
+      "systemd-hibernate.service"
+      "hybrid-sleep.target"
+      "systemd-hybrid-sleep.service"
+
+      # Temporary file creation / cleanup.
+      "systemd-tmpfiles-clean.service"
+      "systemd-tmpfiles-clean.timer"
+      "systemd-tmpfiles-setup.service"
+      "systemd-tmpfiles-setup-dev.service"
+
+      # Reboot stuff
+      "systemd-update-utmp.service"
     ] ++ cfg.additionalUpstreamSystemUnits;
 
   upstreamSystemWants =
@@ -697,6 +702,14 @@ in
       '';
     };
 
+    systemd.minimal = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        If true, make systemd as small as possible. This disables machined, for example
+      '';
+    };
+
   };
 
 
