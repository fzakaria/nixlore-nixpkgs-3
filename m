From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add system.copySystemNixpkgs nixos option
Date: Tue, 11 Jul 2017 21:12:36 +0000
Message-ID: <27313.patch.444a23d0abd5@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313/commits/444a23d0abd5cdd5fa5b9cf4155cfb0638d0784c
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option copies the version of nixpkgs that was used to build the system to
the system path. This is useful for two reasons:

* it allows for reproducing a given system state
* you can easily keep the nixpkgs version that your user uses and that the
  system uses in sync
---
 nixos/modules/system/activation/top-level.nix | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index e9897cc01b6a..aa6451222a8f 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -190,6 +190,18 @@ in
       '';
     };
 
+
+    system.copySystemNixpkgs = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        If enabled, copies the Nixpkgs that was used to build this system
+        and links it from the resulting system
+        (getting to <filename>/run/current-system/nixpkgs</filename>).
+        Note that the `.git` directory is not copied (should it exist) to avoid large build times.
+      '';
+    };
+
     system.extraSystemBuilderCmds = mkOption {
       type = types.lines;
       internal = true;
@@ -241,12 +253,19 @@ in
 
   config = {
 
-    system.extraSystemBuilderCmds =
-      optionalString
+    system.extraSystemBuilderCmds = concatStringsSep "\n" [
+      (optionalString
         config.system.copySystemConfiguration
         ''ln -s '${import ../../../lib/from-env.nix "NIXOS_CONFIG" <nixos-config>}' \
             "$out/configuration.nix"
-        '';
+        '')
+      (optionalString
+        config.system.copySystemNixpkgs
+        ''
+          ln -s '${builtins.filterSource (name: _: baseNameOf name != ".git" && baseNameOf name != "nixpkgs") pkgs.path}' \
+            "$out/nixpkgs"
+        '')
+    ];
 
     system.build.toplevel = system;
 
