From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/redshift: add more options, use toINI
Date: Wed, 20 Mar 2019 16:30:40 +0000
Message-ID: <57975.patch.3c1dd3f10ae6@nixpkgs.nixlore.dev>
In-Reply-To: <57975@nixpkgs.nixlore.dev>
References: <57975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57975/commits/3c1dd3f10ae65d88ff21c0cbe757e5fa1f6500c0
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/redshift.nix | 67 ++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index b7dd7debcb63..bc1d40000fb5 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -47,6 +47,25 @@ in {
       '';
     };
 
+    method = mkOption {
+      type = types.nullOr (types.enum [ "drm" "randr" "vidmode" "dummy" ]);
+      default = null;
+      description = ''
+        Method to use for making the adjustments.
+      '';
+    };
+
+    methodOptions = mkOption {
+      type = types.attrsOf types.str;
+      default = {};
+      description = ''
+        Additional method specific options to pass to redshift.
+      '';
+      example = {
+        crtc = "0";
+      };
+    };
+
     temperature = {
       day = mkOption {
         type = types.int;
@@ -85,6 +104,16 @@ in {
       };
     };
 
+    fade = mkOption {
+      type = types.nullOr types.bool;
+      default = null;
+      apply = lib.mapNullable (f: if f then 1 else 0);
+      description = ''
+        Enable fading between color temperatures when redshift
+        starts or stops.
+      '';
+    };
+
     package = mkOption {
       type = types.package;
       default = pkgs.redshift;
@@ -94,6 +123,15 @@ in {
       '';
     };
 
+    extraConfig = mkOption {
+      type = types.attrsOf types.string;
+      default = {};
+      description = ''
+        Additional options to append to the [redshift]
+        section of the configuration file (see man redshift).
+      '';
+    };
+
     extraOptions = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -123,11 +161,26 @@ in {
 
     systemd.user.services.redshift = 
     let
-      providerString = 
-        if cfg.provider == "manual"
-        then "${cfg.latitude}:${cfg.longitude}"
-        else cfg.provider;
-    in
+      allOptions = {
+          redshift = {
+            temp-day = cfg.temperature.day;
+            temp-night = cfg.temperature.night;
+            brightness-day = cfg.brightness.day;
+            brightness-night = cfg.brightness.night;
+            location-provider = cfg.provider;
+            adjustment-method = cfg.method;
+            fade = cfg.fade;
+          } // cfg.extraConfig;
+          manual = {
+            lat = cfg.latitude;
+            lon = cfg.longitude;
+          };
+        } // lib.optionalAttrs (!builtins.isNull cfg.method) {
+          "${cfg.method}" = cfg.methodOptions;
+        };
+      configFile = lib.generators.toINI {}
+      ( lib.filterAttrsRecursive (n: v: v != null) allOptions );
+   in
     {
       description = "Redshift colour temperature adjuster";
       wantedBy = [ "graphical-session.target" ];
@@ -135,9 +188,7 @@ in {
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/redshift \
-            -l ${providerString} \
-            -t ${toString cfg.temperature.day}:${toString cfg.temperature.night} \
-            -b ${toString cfg.brightness.day}:${toString cfg.brightness.night} \
+          -c ${builtins.toFile "redshift-config" configFile} \
             ${lib.strings.concatStringsSep " " cfg.extraOptions}
         '';
         RestartSec = 3;
