From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] system-libs service: init, use as place to store arch-dependent modules
Date: Wed, 31 May 2017 20:23:52 +0000
Message-ID: <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/6360b80e0979a1c595582044489c7aa6a5c4a278
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have several places in NixOS which use global architecture-dependent modules:

* OpenGL drivers;
* Input methods;
* sane drivers;
* GTK engines;

All of those share common properties:

* They are necessarily "impure";
* They are architecture-dependent -- that is, 32-bit program must use 32-bit modules;
* They are commonly found through hardcoded paths or environment variables.

This patch allows NixOS modules to specify functions that return needed
packages given a package set as value for `libraries.packages`. Those functions are
combined and used to build per-arch environments in
/run/current-system/${system}-lib where `system` is `stdenv.system` for a given
arch. Also we add a way to specify PATH-like variables that refer to those
directories in `libraries.environment`.
---
 nixos/modules/config/system-libs.nix   | 119 +++++++++++++++++++++++++
 nixos/modules/module-list.nix          |   1 +
 nixos/modules/programs/environment.nix |   4 +-
 3 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/config/system-libs.nix

diff --git a/nixos/modules/config/system-libs.nix b/nixos/modules/config/system-libs.nix
new file mode 100644
index 000000000000..5c35274b0bbe
--- /dev/null
+++ b/nixos/modules/config/system-libs.nix
@@ -0,0 +1,119 @@
+# This module defines the packages that appear in
+# /run/current-system/sw.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.libraries;
+
+  system = pkgs.stdenv.system;
+  system32 = pkgs.pkgsi686Linux.stdenv.system;
+
+  pathsToLink = [ "/lib" "/share" "/etc" ];
+
+  mkLibPath = paths: pkgs.buildEnv {
+    name = "libraries";
+    inherit paths pathsToLink;
+    ignoreCollisions = true;
+  };
+
+  mkSanitized = paths: pkgs.buildEnv {
+    name = "sanitized-libraries";
+    inherit paths pathsToLink;
+    ignoreCollisions = true;
+    postBuild = ''
+      for i in $out/lib/*; do
+        if [ -f "$(readlink -f "$i")" ]; then
+          rm "$i"
+        fi
+      done
+    '';
+  };
+
+  libPkgs = zipAttrsWith (name: mkLibPath) cfg.unsafePackages;
+
+  libPath = libPkgs.${system};
+  libPath32 = libPkgs.${system32};
+
+  # We use more "stable" absolute paths in systemd environment and symlinks for users.
+  mkEnv = path: path32: mapAttrs (name: concatMap (suffix: [ "${path}/${suffix}" ] ++ optional cfg.support32Bit "${path32}/${suffix}")) cfg.environment;
+
+in
+
+{
+  options = {
+
+    libraries = {
+
+      packages = mkOption {
+        type = types.listOf (types.attrsOf types.package);
+        default = [];
+        example = literalExample "with pkgs_multiarch; [ mesa ]";
+        description = ''
+          The set of packages that appear in
+          <filename>/run/current-system/''${system}-lib</filename>
+          for each supported architecture. They are supposed
+          to be arch-dependent library plugins, like DRI drivers,
+          input methods etc.
+
+	  <note><para>Packages placed here are stripped of files in
+          <filename>/lib</filename> to avoid library path contamination.</para></note>
+        '';
+      };
+
+      unsafePackages = mkOption {
+        type = types.listOf (types.attrsOf types.package);
+        example = literalExample "with pkgs_multiarch; [ mesa ]";
+        internal = true;
+        description = ''
+          Packages which get into <literal>LD_LIBRARY_PATH</literal>.
+        '';
+      };
+
+      environment = mkOption {
+        type = types.attrsOf (types.listOf types.str);
+        default = {};
+        example = { "LD_LIBRARY_PATH" = [ "lib" ]; };
+        description = ''
+          Relative environment variables that need to be pointed to the libraries.
+	  Each entry has path to libraries prepended for each architecture and
+          concatenated with a colon.
+        '';
+      };
+
+      support32Bit = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to support 32-bit binaries on a 64-bit system.
+        '';
+      };
+
+    };
+
+  };
+
+  config = {
+
+    assertions = lib.singleton {
+      assertion = cfg.support32Bit -> pkgs.stdenv.isx86_64;
+      message = "Option support32Bit only makes sense on a 64-bit system.";
+    };
+
+    systemd.globalEnvironment = mkEnv libPath libPath32;
+    environment.sessionVariables = mkEnv "/run/current-system/${system}-lib" "/run/current-system/${system32}-lib";
+
+    libraries.environment."LD_LIBRARY_PATH" = [ "lib" ]; # FIXME: remove when libglvnd allows us to have fully dynamic OpenGL dispatch.
+    libraries.unsafePackages = [ (zipAttrsWith (name: mkSanitized) cfg.packages) ];
+
+    system.extraSystemBuilderCmds = ''
+      ln -s ${libPath} $out/${system}-lib
+      ${optionalString cfg.support32Bit ''
+        ln -s ${libPath32} $out/${system32}-lib
+      ''}
+    '';
+
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7f94d6569e97..55d1441223da 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -20,6 +20,7 @@
   ./config/swap.nix
   ./config/sysctl.nix
   ./config/system-environment.nix
+  ./config/system-libs.nix
   ./config/system-path.nix
   ./config/timezone.nix
   ./config/unix-odbc-drivers.nix
diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index caf1e9aaf370..a163f4d7effa 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -27,7 +27,9 @@ in
     environment.profiles =
       [ "$HOME/.nix-profile"
         "/nix/var/nix/profiles/default"
-        "/run/current-system/sw"
+        "/run/current-system/${pkgs.stdenv.system}-lib"
+      ] ++ optional config.libraries.support32Bit "/run/current-system/${pkgs.pkgsi686Linux.stdenv.system}-lib" ++
+      [ "/run/current-system/sw"
       ];
 
     # TODO: move most of these elsewhere
