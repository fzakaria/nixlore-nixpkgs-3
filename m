From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: allow multiple ech configurations
Date: Thu, 26 Nov 2026 18:40:14 +0000
Message-ID: <593758.patch.0a3fef2d3138@nixpkgs.nixlore.dev>
In-Reply-To: <593758@nixpkgs.nixlore.dev>
References: <593758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593758/commits/0a3fef2d31386cef32bbef894b0130c3da0c46dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for rotating these keys over time. The first one is the
primary one and all others can be negotiated via HelloRetryRequest.
---
 .../services/web-servers/nginx/default.nix    | 106 +++++++++++-------
 1 file changed, 67 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 2e99cfbf73b4..11ec2e255e32 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -255,9 +255,11 @@ let
               ssl_session_timeout 1d;
             ''}
 
-            ${optionalString cfg.encryptedClientHello.enable ''
-              ssl_ech_file ${cfg.encryptedClientHello.configFile};
-            ''}
+            ${optionalString (cfg.echConfigurations != [ ]) (
+              concatMapStringsSep "\n" (configuration: ''
+                ssl_ech_file ${configuration.configFile};
+              '') cfg.echConfigurations
+            )}
 
             ${optionalString cfg.recommendedBrotliSettings ''
               brotli on;
@@ -649,41 +651,55 @@ in
         '';
       };
 
-      encryptedClientHello = {
-        enable = mkEnableOption "Encrypted Client Hello extension for TLS 1.3";
+      echConfigurations = mkOption {
+        default = [ ];
+        type = types.listOf (
+          types.submodule {
+            options = {
+              configFile = mkOption {
+                type = types.pathWith { inStore = false; };
+                example = "/var/lib/nginx/ech-2026.pem";
+                description = ''
+                  Path to the file containing both private key and ECHConfig in PEM
+                  format.
 
-        configFile = mkOption {
-          type = types.pathWith { inStore = false; };
-          default = "/var/lib/nginx/ech.pem";
-          example = "/run/keys/nginx.ech.pem";
-          description = ''
-            Path to the file containing both private key and ECHConfig in PEM
-            format.
+                  This file will be generated if it does not exist and
+                  {option}`publicName` is set.
 
-            This file will be generated if it does not exist and
-            {option}`services.nginx.encryptedClientHello.publicName` is set.
+                  ::: {.info}
+                  The `ECHConfig` value must be published into a HTTPS resource
+                  record ([RFC 9460]) so clients can retrieve it before setting up
+                  the TLS socket.
+                  :::
 
-            ::: {.info}
-            The `ECHConfig` value must be published into a HTTPS resource
-            record ([RFC 9460]) so clients can retrieve it before setting up
-            the TLS socket.
-            :::
+                  [RFC 9460](https://www.rfc-editor.org/info/rfc9460/)
+                '';
+              };
 
-            [RFC 9460](https://www.rfc-editor.org/info/rfc9460/)
-          '';
-        };
+              publicName = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "ech.example.com";
+                description = ''
+                  Public name advertised in the ECHConfig.
 
-        publicName = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          example = "ech.example.com";
-          description = ''
-            Public name advertised in the ECHConfig.
+                  This name is visible in the outer ClientHello. This is not
+                  necessarily the hostname of the requested website.
 
-            This name is visible in the outer ClientHello. This is not
-            necessarily the hostname of the requested website.
-          '';
-        };
+                  This setting is only required during ECH config generation.
+                '';
+              };
+            };
+          }
+        );
+        description = ''
+          List of ECH configurations, in order of preference.
+
+          The first configuration is advertised to clients in ECH retry
+          configurations. All configurations are used to decrypt incoming
+          connections, allowing previous keys to remain valid during key
+          rotation.
+        '';
       };
 
       recommendedOptimisation = mkOption {
@@ -1462,6 +1478,18 @@ in
       `services.nginx.experimentalZstdSettings` which adds the same configuration as the
       removed option.
     '')
+    (mkRemovedOptionModule [ "services" "nginx" "encryptedClientHello" "enable" ] ''
+      The enable toggle for ECH has been removed. Adding ECH configurations to
+      `sevices.nginx.echConfigurations` is now sufficient.
+    '')
+    (mkRemovedOptionModule [ "services" "nginx" "encryptedClientHello" "configFile" ] ''
+      The nginx module now supports multiple ECH configurations. Migrate your existing
+      configuration into `services.nginx.echConfigurations`.
+    '')
+    (mkRemovedOptionModule [ "services" "nginx" "encryptedClientHello" "publicName" ] ''
+      The nginx module now supports multiple ECH configurations. Migrate your existing
+      configuration into `services.nginx.echConfigurations`.
+    '')
   ];
 
   config = mkIf cfg.enable {
@@ -1619,26 +1647,26 @@ in
         preStart = ''
           ${cfg.preStart}
 
-          ${lib.optionalString cfg.encryptedClientHello.enable ''
-            if [ ! -e "${cfg.encryptedClientHello.configFile}" ]; then
+          ${lib.concatMapStringsSep "\n" (configuration: ''
+            if [ ! -e ${lib.escapeShellArg configuration.configFile} ]; then
               ${
-                if (cfg.encryptedClientHello.publicName != null) then
+                if (configuration.publicName != null) then
                   ''
                     (
                       umask 077
                       ${lib.getExe pkgs.openssl_4_1} ech \
-                        -public_name "${cfg.encryptedClientHello.publicName}" \
-                        -out "${cfg.encryptedClientHello.configFile}"
+                        -public_name ${lib.escapeShellArg configuration.publicName} \
+                        -out ${lib.escapeShellArg configuration.configFile}
                     )
                   ''
                 else
                   ''
-                    echo "ECH config file at ${cfg.encryptedClientHello.configFile} is missing and cannot be generated because `publicName` is not set." >&2
+                    echo "ECH config file at ${lib.escapeShellArg configuration.configFile} is missing and cannot be generated because `publicName` is not set." >&2
                     exit 1
                   ''
               }
             fi
-          ''}
+          '') cfg.echConfigurations}
 
           ${execCommand} -t
         '';
