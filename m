From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Adding service enable option and systemd services file
Date: Thu, 04 Jul 2019 15:54:11 +0000
Message-ID: <64306.patch.95984dbe4f08@nixpkgs.nixlore.dev>
In-Reply-To: <64306@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306/commits/95984dbe4f08b69df26c282be968e6c6a9ea9718
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 31 +++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index e78f42df184f..f4708bf2173f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -21,7 +21,8 @@ let
   enableAutoSnapshots = cfgSnapshots.enable;
   enableAutoScrub = cfgScrub.enable;
   enableZfs = inInitrd || inSystem || enableAutoSnapshots || enableAutoScrub;
-
+  enableZED = cfgZEd.enable;
+  
   kernel = config.boot.kernelPackages;
 
   packages = if config.boot.zfs.enableUnstable then {
@@ -497,6 +498,14 @@ in
     };
 
     services.zfs.zed = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable the ZFS Event Daemon (ZED).
+        '';
+      };
+
       debugLog = mkOption {
         default = null;
         type = types.nullOr types.path;
@@ -853,5 +862,23 @@ in
         };
       };
     })
+    
+    (mkIf enableZED {
+      systemd.services.zfs-zed = {
+        description = "ZFS Event Daemon (zed)";
+        documentation = [ "man:zed(8)" ];
+        wantedBy = [ "zfs.target" ];
+        aliases = [ "zed.service" ];
+        restartIfChanged = true;
+        restartTriggers = [ "on-abort" ];
+        serviceConfig = {
+          Type = "oneshot";
+        };
+        script = ''
+          ${packages.zfsUser}/sbin/zed -F
+        '';
+      };
+    })
+    
   ];
-}
+}
\ No newline at end of file
