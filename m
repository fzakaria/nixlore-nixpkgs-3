From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/88] nixos: Move {fileSystems,swapDevices}.storage
Date: Sun, 25 Dec 2016 06:10:37 +0000
Message-ID: <21403.patch.cd71d31fc207@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/cd71d31fc207a0d806f427c5f3b5101e7f1aba97
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially had these options in the storage module before actually
adding them to <nixpkgs>. Now it's time to put them back into the
storage module so that we have everything that's related to the module
in one place, so that we can do even more comprehensive type checking.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/config/swap.nix       | 10 ----------
 nixos/modules/tasks/filesystems.nix | 10 ----------
 nixos/modules/tasks/storage.nix     | 28 ++++++++++++++++++++++++++++
 3 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index fa2d69b60edb..0af0badab2ee 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -15,16 +15,6 @@ let
         description = "Path of the device.";
       };
 
-      storage = mkOption {
-        default = null;
-        example = "partition.swap";
-        type = types.nullOr types.str;
-        description = ''
-          Storage device from <option>storage.*</option> to use for
-          this swap device.
-        '';
-      };
-
       label = mkOption {
         example = "swap";
         type = types.str;
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 7ec206a7f770..e3c35cbdec4f 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -64,16 +64,6 @@ let
 
     options = {
 
-      storage = mkOption {
-        default = null;
-        example = "partition.root";
-        type = types.nullOr types.str;
-        description = ''
-          Storage device from <option>storage.*</option> to use for
-          this file system.
-        '';
-      };
-
       label = mkOption {
         default = null;
         example = "root-partition";
diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index ae389e3b5c71..0354fa54ce97 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -308,4 +308,32 @@ in
     default = {};
     description = "Storage configuration for a ${attrs.description}.";
   }) deviceTypes;
+
+  options.fileSystems = mkOption {
+    type = types.loaOf (types.submodule {
+      options.storage = mkOption {
+        default = null;
+        example = "partition.root";
+        type = types.nullOr types.str;
+        description = ''
+          Storage device from <option>storage.*</option> to use for
+          this file system.
+        '';
+      };
+    });
+  };
+
+  options.swapDevices = mkOption {
+    type = types.listOf (types.submodule {
+      options.storage = mkOption {
+        default = null;
+        example = "partition.swap";
+        type = types.nullOr types.str;
+        description = ''
+          Storage device from <option>storage.*</option> to use for
+          this swap device.
+        '';
+      };
+    });
+  };
 }
