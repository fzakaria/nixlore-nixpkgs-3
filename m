From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Option for disabling individual special fs
Date: Wed, 07 Sep 2016 09:38:38 +0000
Message-ID: <18391.patch.81b9d91b794f@nixpkgs.nixlore.dev>
In-Reply-To: <18391@nixpkgs.nixlore.dev>
References: <18391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18391/commits/81b9d91b794f229a6d0600f632c3b5bbf6213240
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases, we don't want NixOS to mount certain special
file systems. For example, some container systems handle this
themselves. This commit adds an option for disabling NixOS
management of individual file systems.
---
 nixos/modules/tasks/filesystems.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 3c822c8716d0..c9e3ed863a3d 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -24,6 +24,15 @@ let
 
     options = {
 
+      enabled = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Specifies if NixOS should mount this special file system or not.
+          This option can be used to turn off mounting of specific file systems.
+        '';
+      };
+
       mountPoint = mkOption {
         example = "/mnt/usb";
         type = types.str;
@@ -205,7 +214,7 @@ in
 
     # Export for use in other modules
     system.build.fileSystems = fileSystems;
-    system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (attrValues config.boot.specialFileSystems)).result;
+    system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (filter (fs: fs.enabled) (attrValues config.boot.specialFileSystems))).result;
 
     boot.supportedFilesystems = map (fs: fs.fsType) fileSystems;
 
@@ -290,11 +299,10 @@ in
       "/dev" = { fsType = "devtmpfs"; options = [ "nosuid" "strictatime" "mode=755" "size=${config.boot.devSize}" ]; };
       "/dev/shm" = { fsType = "tmpfs"; options = [ "nosuid" "nodev" "strictatime" "mode=1777" "size=${config.boot.devShmSize}" ]; };
       "/dev/pts" = { fsType = "devpts"; options = [ "nosuid" "noexec" "mode=620" "gid=${toString config.ids.gids.tty}" ]; };
-    } // optionalAttrs (!config.boot.isContainer) {
       # systemd-nspawn populates /sys by itself, and remounting it causes all
       # kinds of weird issues (most noticeably, waiting for host disk device
       # nodes).
-      "/sys" = { fsType = "sysfs"; options = [ "nosuid" "noexec" "nodev" ]; };
+      "/sys" = { enabled = !config.boot.isContainer; fsType = "sysfs"; options = [ "nosuid" "noexec" "nodev" ]; };
     };
 
   };
