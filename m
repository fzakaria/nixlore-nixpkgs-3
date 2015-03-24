From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] nixos: transform envronment.noXlibs into a bit more powerful environment.xlibs
Date: Tue, 24 Mar 2015 22:17:48 +0000
Message-ID: <6969.patch.b04e26830e43@nixpkgs.nixlore.dev>
In-Reply-To: <6969@nixpkgs.nixlore.dev>
References: <6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6969/commits/b04e26830e43c1aebc08f9b7d0ab41a08e3bf609
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 52 ++++++++++++++++++++++--------
 nixos/modules/profiles/minimal.nix |  2 +-
 nixos/modules/rename.nix           |  1 +
 3 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index 47393c9d3f5c..eaccec834cff 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -5,28 +5,52 @@
 
 with lib;
 
+let
+  cfg = config.environment.xlibs;
+in
+
 {
   options = {
-    environment.noXlibs = mkOption {
-      type = types.bool;
-      default = false;
+    environment.xlibs = mkOption {
+      type = types.enum ["yes" "no-nixos" "no"];
+      default = "yes";
       description = ''
-        Switch off the options in the default configuration that
-        require X11 libraries. This includes client-side font
-        configuration and SSH forwarding of X11 authentication
-        in. Thus, you probably do not want to enable this option if
+        Whenever X11-related libraries are allowed in the system.
+
+        <literal>yes</literal> allows unrestricted usage (the default).
+
+        <literal>no-nixos</literal> switches off the options in the
+        default configuration that require X11 libraries. This
+        includes client-side font configuration and SSH forwarding of
+        X11 authentication in. Thus, you probably do not want this if
         you want to run X11 programs on this machine via SSH.
+
+        <literal>no</literal> does the same stuff as
+        <literal>no-nixos</literal> but also completely disallows any
+        X11-related libraries in nixpkgs. Thus, you probably do not
+        want this if you want to have anything X11-capable in
+        <option>environment.systemPackages</option> or NixOS services.
       '';
     };
   };
 
-  config = mkIf config.environment.noXlibs {
-    programs.ssh.setXAuthLocation = false;
-    security.pam.services.su.forwardXAuth = lib.mkForce false;
+  config = mkMerge [
+    (mkIf (cfg != "yes") {
+      programs.ssh.setXAuthLocation = false;
+      security.pam.services.su.forwardXAuth = lib.mkForce false;
 
-    fonts.fontconfig.enable = false;
+      fonts.fontconfig.enable = false;
 
-    nixpkgs.config.packageOverrides = pkgs:
-      { dbus = pkgs.dbus.override { useX11 = false; }; };
-  };
+      nixpkgs.config = {
+        dbus.x11Support = false;
+        python27.x11Support = false;
+      };
+    })
+    (mkIf (cfg == "no") {
+      nixpkgs.config.packageOverrides = pkgs: {
+        xorg = {};
+        xlibsWrapper = {};
+      };
+    })
+  ];
 }
diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index 5067622aaf16..aab874c2aad0 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -4,5 +4,5 @@
 { config, lib, pkgs, ... }:
 
 {
-  environment.noXlibs = true;
+  environment.xlibs = "no";
 }
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index e820b2cb9ce4..9a3d777cdd70 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -75,6 +75,7 @@ in zipModules ([]
 ++ obsolete [ "environment" "x11Packages" ] [ "environment" "systemPackages" ]
 ++ obsolete [ "environment" "enableBashCompletion" ] [ "programs" "bash" "enableCompletion" ]
 ++ obsolete [ "environment" "nix" ] [ "nix" "package" ]
+++ deprecated [ "environment" "noXlibs" ] [ "environment" "xlibs" ]
 ++ obsolete [ "fonts" "enableFontConfig" ] [ "fonts" "fontconfig" "enable" ]
 ++ obsolete [ "fonts" "extraFonts" ] [ "fonts" "fonts" ]
 
