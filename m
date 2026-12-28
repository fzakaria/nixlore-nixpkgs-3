From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: default value for `configFile` in echConfigurations
Date: Mon, 28 Dec 2026 21:39:35 +0000
Message-ID: <608675.patch.399c7c211938@nixpkgs.nixlore.dev>
In-Reply-To: <608675@nixpkgs.nixlore.dev>
References: <608675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608675/commits/399c7c211938d36f0ebd8187e836391884963dc1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/pull/593758#discussion_r5068159291
---
 .../services/web-servers/nginx/default.nix    | 65 ++++++++++---------
 1 file changed, 35 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b156d6d844b0..4fe74b3d7c48 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -665,43 +665,48 @@ in
       echConfigurations = mkOption {
         default = [ ];
         type = types.listOf (
-          types.submodule {
-            options = {
-              configFile = mkOption {
-                type = types.pathWith { inStore = false; };
-                example = "/var/lib/nginx/ech-2026.pem";
-                description = ''
-                  Path to the file containing both private key and ECHConfig in PEM
-                  format.
+          types.submodule (
+            { config, ... }: {
+              config = {
+                configFile = lib.mkIf (config.publicName != null) "/var/lib/nginx/ech-${config.publicName}.pem";
+              };
+              options = {
+                configFile = mkOption {
+                  type = types.pathWith { inStore = false; };
+                  defaultText = lib.literalExpression ''mkIf (publicName != null) "/var/lib/nginx/ech-''${publicName}.pem"'';
+                  description = ''
+                    Path to the file containing both private key and ECHConfig in PEM
+                    format.
 
-                  This file will be generated if it does not exist and
-                  {option}`publicName` is set.
+                    This file will be generated if it does not exist and
+                    {option}`publicName` is set.
 
-                  ::: {.info}
-                  The `ECHConfig` value must be published into a HTTPS resource
-                  record ([RFC 9460]) so clients can retrieve it before setting up
-                  the TLS socket.
-                  :::
+                    ::: {.info}
+                    The `ECHConfig` value must be published into a HTTPS resource
+                    record ([RFC 9460]) so clients can retrieve it before setting up
+                    the TLS socket.
+                    :::
 
-                  [RFC 9460](https://www.rfc-editor.org/info/rfc9460/)
-                '';
-              };
+                    [RFC 9460](https://www.rfc-editor.org/info/rfc9460/)
+                  '';
+                };
 
-              publicName = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                example = "ech.example.com";
-                description = ''
-                  Public name advertised in the ECHConfig.
+                publicName = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = "ech.example.com";
+                  description = ''
+                    Public name advertised in the ECHConfig.
 
-                  This name is visible in the outer ClientHello. This is not
-                  necessarily the hostname of the requested website.
+                    This name is visible in the outer ClientHello. This is not
+                    necessarily the hostname of the requested website.
 
-                  This setting is only required during ECH config generation.
-                '';
+                    This setting is only required during ECH config generation.
+                  '';
+                };
               };
-            };
-          }
+            }
+          )
         );
         description = ''
           List of ECH configurations, in order of preference.
