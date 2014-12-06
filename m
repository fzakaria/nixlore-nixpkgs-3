From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] sal: fixes, supervisor update support
Date: Sat, 06 Dec 2014 17:48:07 +0000
Message-ID: <5246.patch.6aa8216d80dd@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246/commits/6aa8216d80dd601290c1eecc8cf3b0b0162a9900
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 services/process-managers/docker/fig.nix      |  2 +-
 .../process-managers/docker/module-list.nix   | 18 ---------------
 services/process-managers/docker/module.nix   | 23 ++++++++++++++++++-
 services/process-managers/docker/test.nix     | 14 +++++++----
 .../process-managers/supervisor/default.nix   | 19 +++++++++++----
 .../process-managers/supervisor/module.nix    | 10 +++++---
 services/service-config.nix                   |  4 ++--
 7 files changed, 57 insertions(+), 33 deletions(-)

diff --git a/services/process-managers/docker/fig.nix b/services/process-managers/docker/fig.nix
index fb2d9740d07b..a12fad3bab40 100644
--- a/services/process-managers/docker/fig.nix
+++ b/services/process-managers/docker/fig.nix
@@ -4,7 +4,7 @@ with pkgs.lib;
 
 let
   config = (evalModules {
-    modules = [configuration] ++ (import ./module-list.nix);
+    modules = [./module.nix configuration];
     args = { inherit pkgs; };
   }).config;
 
diff --git a/services/process-managers/docker/module-list.nix b/services/process-managers/docker/module-list.nix
index 575acbc4f3f9..9fabc7b38fef 100644
--- a/services/process-managers/docker/module-list.nix
+++ b/services/process-managers/docker/module-list.nix
@@ -1,21 +1,3 @@
 [
   ./module.nix
-  ../../assertions.nix
-  ../../../nixos/modules/misc/ids.nix
-  ../../../nixos/modules/config/users-groups.nix
-  ../../../nixos/modules/system/activation/activation-script.nix
-  ../../../nixos/modules/system/etc/etc.nix
-  ../../../nixos/modules/security/setuid-wrappers.nix
-  ../../../nixos/modules/security/pam.nix
-  ../../../nixos/modules/security/pam_usb.nix
-  ../../../nixos/modules/config/system-environment.nix
-  ../../../nixos/modules/config/nsswitch.nix
-  ../../../nixos/modules/config/timezone.nix
-  ../../../nixos/modules/programs/shadow.nix
-  ../../../nixos/modules/programs/bash/bash.nix
-  ../../../nixos/modules/programs/environment.nix
-  ../../../nixos/modules/config/system-path.nix
-  ../../../nixos/modules/config/shells-environment.nix
-  ../../../nixos/modules/services/misc/nix-daemon.nix
-  ../../../nixos/modules/misc/version.nix
 ] ++ (import ../../module-list.nix)
diff --git a/services/process-managers/docker/module.nix b/services/process-managers/docker/module.nix
index 65815d80687a..dcfc812bee1b 100644
--- a/services/process-managers/docker/module.nix
+++ b/services/process-managers/docker/module.nix
@@ -130,7 +130,7 @@ let
     environment = mkOption {
       description = "Docker container exposed environment variables.";
       default = {};
-      type = types.attrsOf types.str;
+      type = types.attrsOf (types.either types.str types.package);
     };
 
     links = mkOption {
@@ -218,6 +218,27 @@ let
   };
 
 in {
+  imports = [
+    ../../assertions.nix
+    ../../../nixos/modules/misc/ids.nix
+    ../../../nixos/modules/config/users-groups.nix
+    ../../../nixos/modules/system/activation/activation-script.nix
+    ../../../nixos/modules/system/etc/etc.nix
+    ../../../nixos/modules/security/setuid-wrappers.nix
+    ../../../nixos/modules/security/pam.nix
+    ../../../nixos/modules/security/pam_usb.nix
+    ../../../nixos/modules/config/system-environment.nix
+    ../../../nixos/modules/config/nsswitch.nix
+    ../../../nixos/modules/config/timezone.nix
+    ../../../nixos/modules/programs/shadow.nix
+    ../../../nixos/modules/programs/bash/bash.nix
+    ../../../nixos/modules/programs/environment.nix
+    ../../../nixos/modules/config/system-path.nix
+    ../../../nixos/modules/config/shells-environment.nix
+    ../../../nixos/modules/services/misc/nix-daemon.nix
+    ../../../nixos/modules/misc/version.nix
+  ] ++ (import ../../module-list.nix);
+
   options = {
     system.build = mkOption {
       internal = true;
diff --git a/services/process-managers/docker/test.nix b/services/process-managers/docker/test.nix
index ac8731e6ff42..b744177a2bf1 100644
--- a/services/process-managers/docker/test.nix
+++ b/services/process-managers/docker/test.nix
@@ -1,8 +1,14 @@
 { config, pkgs, ... }:
 
 {
-  services.postgresql.enable = true;
-  services.postgresql.package = pkgs.postgresql;
-  services.mongodb.enable = true;
-  sal.docker.containers.postgresql.redirects.mongodb.port = 10000;
+  #services.postgresql.enable = true;
+  #services.postgresql.package = pkgs.postgresql;
+  #services.postgresql.port = 65100;
+  #services.elasticsearch.enable = true;
+  #services.influxdb.enable = true;
+  #services.nginx.enable = true;
+  services.logstash.enable = true;
+  services.logstash.enableWeb = true;
+  #services.graphite.api.enable = true;
+  #services.graphite.seyren.enable = true;
 }
diff --git a/services/process-managers/supervisor/default.nix b/services/process-managers/supervisor/default.nix
index 5110ea9cc761..af0e727ef5df 100644
--- a/services/process-managers/supervisor/default.nix
+++ b/services/process-managers/supervisor/default.nix
@@ -7,13 +7,13 @@ let
 
   config = (evalModules {
     modules = [
-      configuration ./module.nix ../../assertions.nix
+      configuration ./module.nix
       {
         sal.processManager.supports.privileged = false;
         sal.supervisor.unprivilegedUser = "nobody";
         sal.supervisor.stateDir = "/tmp/services";
       }
-    ] ++ (import ../../module-list.nix);
+    ];
     args = { inherit pkgs; };
   }).config;
 
@@ -27,13 +27,18 @@ let
       mkdir -p "${config.sal.supervisor.stateDir}"/{run,log}
     fi
 
+    cp ${config.sal.supervisor.config} "${config.sal.supervisor.stateDir}/supervisord.conf"
+    chmod +w "${config.sal.supervisor.stateDir}/supervisord.conf"
+
     # Run supervisord
-    exec ${supervisor}/bin/supervisord -c "${config.sal.supervisor.config}" $extraFlags "$@"
+    exec ${supervisor}/bin/supervisord -c "${config.sal.supervisor.stateDir}/supervisord.conf" $extraFlags "$@"
   '';
 
   supervisorctlWrapper = pkgs.writeScript "supervisorctl-wrapper" ''
     #!${pkgs.stdenv.shell}
-    exec ${supervisor}/bin/supervisorctl -c "${config.sal.supervisor.config}" "$@"
+    cp ${config.sal.supervisor.config} "${config.sal.supervisor.stateDir}/supervisord.conf"
+    chmod +w "${config.sal.supervisor.stateDir}/supervisord.conf"
+    exec ${supervisor}/bin/supervisorctl -c "${config.sal.supervisor.stateDir}/supervisord.conf" "$@"
   '';
 
   stopServices = pkgs.writeScript "stopServices" ''
@@ -41,6 +46,11 @@ let
     ${supervisorctlWrapper} shutdown
   '';
 
+  updateServices = pkgs.writeScript "updateServices" ''
+    #!${pkgs.stdenv.shell}
+    ${supervisorctlWrapper} update
+  '';
+
   servicesControl  = pkgs.stdenv.mkDerivation {
     name = "${name}-servicesControl";
 
@@ -50,6 +60,7 @@ let
       mkdir -p $out/bin/
       ln -s ${supervisordWrapper} $out/bin/${name}-start-services
       ln -s ${stopServices} $out/bin/${name}-stop-services
+      ln -s ${updateServices} $out/bin/${name}-update-services
       ln -s ${supervisorctlWrapper} $out/bin/${name}-control-services
     '');
   };
diff --git a/services/process-managers/supervisor/module.nix b/services/process-managers/supervisor/module.nix
index 711eadbe623c..8e67c7e2b513 100644
--- a/services/process-managers/supervisor/module.nix
+++ b/services/process-managers/supervisor/module.nix
@@ -180,6 +180,10 @@ let
     };
   };
 in {
+  imports = [
+    ../../assertions.nix
+  ] ++ (import ../../module-list.nix);
+
   options = {
     sal.supervisor = {
       services = mkOption {
@@ -250,7 +254,7 @@ in {
         let
           command = if cmd == null then null else
             if cmd.command != "" then cmd.command
-            else if cmd.script != null then cmd.script
+            else if cmd.script != "" then cmd.script
             else null;
 
         in if command != null then ''
@@ -277,11 +281,11 @@ in {
 
         # Setup SIGTERM trap
         _term() {
-          ${if service.stop.command == "" && service.stop.script == null then
+          ${if service.stop.command == "" && service.stop.script == "" then
             ''timeout ${toString service.stop.timeout} \
               kill -${toString service.stop.stopSignal} ${pm.envNames.mainPid.var} 2>/dev/null''
           else
-            mkScript config.service.stop
+            mkScript service.stop
           }
         }
 
diff --git a/services/service-config.nix b/services/service-config.nix
index 03da5d5c298a..595570f6c0ba 100644
--- a/services/service-config.nix
+++ b/services/service-config.nix
@@ -30,8 +30,8 @@ rec {
     };
 
     script = mkOption {
-      default = null;
-      type = types.nullOr (types.either types.lines types.package);
+      default = "";
+      type = types.lines;
       description = "Script to execute.";
     };
 
