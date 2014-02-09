From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add ibus module
Date: Sun, 09 Feb 2014 04:38:52 +0000
Message-ID: <1713.patch.4e61e75df615@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713/commits/4e61e75df61576e3ca5bcf9f6aafe29636d0ceac
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/programs/ibus.nix             | 30 +++++++++++++++++++++
 pkgs/development/libraries/ibus/default.nix |  3 ++-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/ibus.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5d52f71c9ffb..22ac144e0857 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -47,6 +47,7 @@
   ./programs/bash/command-not-found.nix
   ./programs/blcr.nix
   ./programs/environment.nix
+  ./programs/ibus.nix
   ./programs/info.nix
   ./programs/shadow.nix
   ./programs/shell.nix
diff --git a/nixos/modules/programs/ibus.nix b/nixos/modules/programs/ibus.nix
new file mode 100644
index 000000000000..11cd938c0403
--- /dev/null
+++ b/nixos/modules/programs/ibus.nix
@@ -0,0 +1,30 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+  cfg = config.programs.ibus;
+
+in {
+  options = {
+    programs.ibus.enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Enable Intelligent Input Bus (ibus)";
+    };
+
+    programs.ibus.engines = mkOption {
+      type = types.listOf types.path;
+      default = [];
+      example = [ pkgs.ibus_chewing ];
+      description = "A list of ibus engines to enable";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # Need to add dconf, or otherwise dbus will complain that it cannot find ca.desrt.dconf.service.
+    environment.systemPackages = [ pkgs.ibus pkgs.gnome3.dconf ] ++ cfg.engines;
+    environment.pathsToLink = [ "/share/ibus/component" ];
+  };
+}
diff --git a/pkgs/development/libraries/ibus/default.nix b/pkgs/development/libraries/ibus/default.nix
index 75eb1b4134c0..e214cba8edd4 100644
--- a/pkgs/development/libraries/ibus/default.nix
+++ b/pkgs/development/libraries/ibus/default.nix
@@ -27,7 +27,8 @@ stdenv.mkDerivation rec {
                        --prefix PYTHONPATH : "$(toPythonPath ${pygobject3})" \
                        --prefix LD_LIBRARY_PATH : "${gnome3.gtk3}/lib:${atk}/lib:$out/lib" \
                        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
-                       --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules"
+                       --prefix GIO_EXTRA_MODULES : "${gnome3.dconf}/lib/gio/modules" \
+                       --prefix IBUS_COMPONENT_PATH : "/run/current-system/sw/share/ibus/component"
     done
   '';
 
