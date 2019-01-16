From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/programs/dconf: link and compile schemas
Date: Wed, 16 Jan 2019 19:08:31 +0000
Message-ID: <54083.patch.c2ae9d967e27@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083/commits/c2ae9d967e273e45dd2b1192e5d00004a93376d7
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides global access to the gsettigs schemas of installed packages.
---
 nixos/modules/programs/dconf.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 9c9765b06b6f..1ce06b2da753 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -32,6 +32,24 @@ in
     environment.etc = optionals (cfg.profiles != {})
       (mapAttrsToList mkDconfProfile cfg.profiles);
 
+    environment.extraSetup = optionalString cfg.enable ''
+      if [ -d  $out/share/gsettings-schemas/ ]; then
+        # Create the standard schemas directory
+        mkdir -p $out/share/glib-2.0/schemas
+
+        # symlink any schema files to the standard schema directory
+        for d in $out/share/gsettings-schemas/*; do
+          # Force symlink, in case there's duplicates
+          ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas
+        done
+
+        # and compile them
+        if [ -w $out/share/glib-2.0/schemas ]; then
+          ${pkgs.glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+        fi
+      fi
+    '';
+
     services.dbus.packages = [ pkgs.gnome3.dconf ];
 
     environment.variables.GIO_EXTRA_MODULES = optional cfg.enable
