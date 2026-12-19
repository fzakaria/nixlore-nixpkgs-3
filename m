From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pocket-id: allow lists and attrsets for settings, add example
Date: Sat, 19 Dec 2026 20:01:32 +0000
Message-ID: <604780.patch.090fbb45671d@nixpkgs.nixlore.dev>
In-Reply-To: <604780@nixpkgs.nixlore.dev>
References: <604780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604780/commits/090fbb45671d1ac324caffc5ba476c3be4b00815
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 35 +++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index b86e982e25c1..a6aa556f3a21 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -10,7 +10,10 @@ let
     concatMap
     concatStringsSep
     getExe
+    isAttrs
+    isList
     maintainers
+    mapAttrs
     mkEnableOption
     mkIf
     mkOption
@@ -21,6 +24,11 @@ let
   inherit (lib.types)
     attrsOf
     bool
+    float
+    int
+    listOf
+    nullOr
+    oneOf
     path
     str
     submodule
@@ -29,7 +37,10 @@ let
   cfg = config.services.pocket-id;
 
   format = pkgs.formats.keyValue { };
-  settingsFile = format.generate "pocket-id-env-vars" cfg.settings;
+  jsonFormat = pkgs.formats.json { };
+  settingsFile = format.generate "pocket-id-env-vars" (
+    mapAttrs (_: v: if isAttrs v || isList v then builtins.toJSON v else v) cfg.settings
+  );
 
   exportCredentials =
     n: _: ''export ${n}="$(${config.systemd.package}/bin/systemd-creds cat ${n}_FILE)"'';
@@ -85,7 +96,16 @@ in
 
     settings = mkOption {
       type = submodule {
-        freeformType = format.type;
+        freeformType = attrsOf (
+          nullOr (oneOf [
+            bool
+            int
+            float
+            str
+            (attrsOf jsonFormat.type)
+            (listOf jsonFormat.type)
+          ])
+        );
 
         options = {
           APP_URL = mkOption {
@@ -118,10 +138,21 @@ in
 
       default = { };
 
+      example = {
+        APP_URL = "https://id.example.com";
+        TRUST_PROXY = true;
+        ENABLED_FEATURES = [ "cimd" ];
+        APPEARANCE = {
+          signInLayout = "card";
+        };
+      };
+
       description = ''
         Environment variables to be passed.
 
         See [PocketID environment variables](https://pocket-id.org/docs/configuration/environment-variables).
+
+        Attribute sets and lists are serialized to JSON.
       '';
     };
 
