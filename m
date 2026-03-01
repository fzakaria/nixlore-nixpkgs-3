From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tmp: use internal option to share tmpfs mount options with QEMU
Date: Sun, 01 Mar 2026 02:51:17 +0000
Message-ID: <495404.patch.72832467a562@nixpkgs.nixlore.dev>
In-Reply-To: <495404@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404/commits/72832467a56204af778e14c2a0e212bfa23749dc
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix        | 32 ++++++++++++++++--------
 nixos/modules/virtualisation/qemu-vm.nix | 10 ++------
 2 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index c8286979ff41..630cc9fbddc1 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -60,25 +60,37 @@ in
           :::
         '';
       };
+
+      # These options are also shared with virtualisation/qemu-vm.nix
+      tmpfsFinalOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        readOnly = true;
+        internal = true;
+        description = ''
+          Final list of options that will be used for the {file}`/tmp` tmpfs
+          mount.
+        '';
+      };
     };
   };
 
   config = {
-    # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
+    boot.tmp.tmpfsFinalOptions = [
+      "mode=1777"
+      "strictatime"
+      "rw"
+      "nosuid"
+      "nodev"
+      "size=${toString cfg.tmpfsSize}"
+      "huge=${cfg.tmpfsHugeMemoryPages}"
+    ];
+
     systemd.mounts = lib.mkIf cfg.useTmpfs [
       {
         what = "tmpfs";
         where = "/tmp";
         type = "tmpfs";
-        mountConfig.Options = lib.concatStringsSep "," [
-          "mode=1777"
-          "strictatime"
-          "rw"
-          "nosuid"
-          "nodev"
-          "size=${toString cfg.tmpfsSize}"
-          "huge=${cfg.tmpfsHugeMemoryPages}"
-        ];
+        mountConfig.Options = lib.concatStringsSep "," cfg.tmpfsFinalOptions;
       }
     ];
 
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..3efe2c1f2fec 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1436,14 +1436,8 @@ in
           device = "tmpfs";
           fsType = "tmpfs";
           neededForBoot = true;
-          # Sync with systemd's tmp.mount;
-          options = [
-            "mode=1777"
-            "strictatime"
-            "nosuid"
-            "nodev"
-            "size=${toString config.boot.tmp.tmpfsSize}"
-          ];
+          # Sync with systemd's tmp.mount
+          options = config.boot.tmp.tmpfsFinalOptions;
         };
         "/nix/store" = lib.mkIf (cfg.useNixStoreImage || cfg.mountHostNixStore) (
           if cfg.writableStore then
