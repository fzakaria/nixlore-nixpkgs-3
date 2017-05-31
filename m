From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] sane service: use libraries.packages
Date: Wed, 31 May 2017 20:23:56 +0000
Message-ID: <26287.patch.4a53e7b33822@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/4a53e7b3382298313695fe5ccdd877f99c9613ed
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware.sane.extraBackends` is now a function.
---
 nixos/modules/services/hardware/sane.nix | 31 ++++++++++++------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index d651ccaa5776..14402e3723f5 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -4,10 +4,6 @@ with lib;
 
 let
 
-  pkg = if config.hardware.sane.snapshot
-    then pkgs.sane-backends-git
-    else pkgs.sane-backends;
-
   sanedConf = pkgs.writeTextFile {
     name = "saned.conf";
     destination = "/etc/sane.d/saned.conf";
@@ -26,13 +22,16 @@ let
     '';
   };
 
-  env = {
-    SANE_CONFIG_DIR = config.hardware.sane.configDir;
-    LD_LIBRARY_PATH = [ "${saneConfig}/lib/sane" ];
-  };
+  backendsArch =
+    [ ( if config.hardware.sane.snapshot
+        then pkgs_multiarch.sane-backends-git
+        else pkgs_multiarch.sane-backends )
+    ] ++ config.hardware.sane.extraBackends;
+  backends = map (x: x.${pkgs.stdenv.system}) backendsArch;
 
-  backends = [ pkg netConf ] ++ optional config.services.saned.enable sanedConf ++ config.hardware.sane.extraBackends;
-  saneConfig = pkgs.mkSaneConfig { paths = backends; };
+  configPaths = backends ++ [ netConf ] ++ optional config.services.saned.enable sanedConf;
+
+  saneConfig = pkgs.mkSaneConfig { paths = configPaths; };
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
 
@@ -63,7 +62,7 @@ in
     };
 
     hardware.sane.extraBackends = mkOption {
-      type = types.listOf types.path;
+      type = types.listOf (types.attrsOf types.package);
       default = [];
       description = ''
         Packages providing extra SANE backends to enable.
@@ -72,11 +71,11 @@ in
           The example contains the package for HP scanners.
         </para></note>
       '';
-      example = literalExample "[ pkgs.hplipWithPlugin ]";
+      example = literalExample "[ pkgs_multiarch.hplipWithPlugin ]";
     };
 
     hardware.sane.configDir = mkOption {
-      type = types.string;
+      type = types.path;
       internal = true;
       description = "The value of SANE_CONFIG_DIR.";
     };
@@ -120,11 +119,14 @@ in
     (mkIf enabled {
       hardware.sane.configDir = mkDefault "${saneConfig}/etc/sane.d";
 
+      environment.etc."sane.d".source = config.hardware.sane.configDir;
       environment.systemPackages = backends;
-      environment.sessionVariables = env;
       services.udev.packages = backends;
+      libraries.packages = backendsArch;
 
       users.extraGroups."scanner".gid = config.ids.gids.scanner;
+
+      libraries.environment."LD_LIBRARY_PATH" = [ "lib/sane" ];
     })
 
     (mkIf config.services.saned.enable {
@@ -132,7 +134,6 @@ in
 
       systemd.services."saned@" = {
         description = "Scanner Service";
-        environment = mapAttrs (name: val: toString val) env;
         serviceConfig = {
           User = "scanner";
           Group = "scanner";
