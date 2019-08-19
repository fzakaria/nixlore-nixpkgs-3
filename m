From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/gvfs: add package option
Date: Mon, 19 Aug 2019 18:38:05 +0000
Message-ID: <66956.patch.eb127d20052b@nixpkgs.nixlore.dev>
In-Reply-To: <66956@nixpkgs.nixlore.dev>
References: <66956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66956/commits/eb127d20052b3b8ff3bbcf94333587f305b24e82
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gvfs.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/gvfs.nix b/nixos/modules/services/desktops/gvfs.nix
index d4dff555848d..5e18fd4cb702 100644
--- a/nixos/modules/services/desktops/gvfs.nix
+++ b/nixos/modules/services/desktops/gvfs.nix
@@ -4,6 +4,12 @@
 
 with lib;
 
+let
+
+  cfg = config.services.gvfs;
+
+in
+
 {
 
   # Added 2019-08-19
@@ -21,6 +27,13 @@ with lib;
 
       enable = mkEnableOption "GVfs, a userspace virtual filesystem";
 
+      # gvfs can be built with multiple configurations
+      package = mkOption {
+        type = types.package;
+        default = pkgs.gnome3.gvfs;
+        description = "Which GVfs package to use.";
+      };
+
     };
 
   };
@@ -28,13 +41,13 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.gvfs.enable {
+  config = mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.gnome3.gvfs ];
+    environment.systemPackages = [ cfg.package ];
 
-    services.dbus.packages = [ pkgs.gnome3.gvfs ];
+    services.dbus.packages = [ cfg.package ];
 
-    systemd.packages = [ pkgs.gnome3.gvfs ];
+    systemd.packages = [ cfg.package ];
 
     services.udev.packages = [ pkgs.libmtp.bin ];
 
