From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/88] nixos/storage: Set clear if initlabel is true
Date: Sun, 25 Dec 2016 06:10:35 +0000
Message-ID: <21403.patch.51f85bd25166@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/51f85bd25166080890ab35b457b6bbe1f33d63d0
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the functionality of what's already documented in the
description of initlabel.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 38 +++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index d04d88e8b582..c822c59a445e 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -160,22 +160,28 @@ let
     };
   };
 
-  diskOptions.options = {
-    clear = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Clear the partition table of this device.
-      '';
-    };
-
-    initlabel = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Create a new disk label for this device (implies
-        <option>clear</option>).
-      '';
+  diskOptions = { config, ... }: {
+    options = {
+      clear = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Clear the partition table of this device.
+        '';
+      };
+
+      initlabel = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Create a new disk label for this device (implies
+          <option>clear</option>).
+        '';
+      };
+    };
+
+    config = lib.mkIf config.initlabel {
+      clear = true;
     };
   };
 
