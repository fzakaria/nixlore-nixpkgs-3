From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding services.nginx.http.servers option which can be used to define servers in nginx's http section
Date: Sun, 25 Jan 2015 16:02:43 +0000
Message-ID: <5956.patch.936e608d0d8e@nixpkgs.nixlore.dev>
In-Reply-To: <5956@nixpkgs.nixlore.dev>
References: <5956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5956/commits/936e608d0d8e07df0bf173352e3f0b7572a4f1d1
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/default.nix    | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0af1b58b7cae..2d4cd3a6e45b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -63,6 +63,73 @@ in
         description = "Configuration lines to be appended inside of the http {} block.";
       };
 
+      http.servers = mkOption {
+        description = ''
+          http servers
+        '';
+
+        default = {};
+
+        type = types.loaOf (types.submodule (
+          {
+            options = {
+              server_name = mkOption {
+                description = "name_servers option contents as list of strings.";
+                type = types.listOf types.string;
+              };
+              listen = mkOption {
+                description = ''
+                  Either port or IP:PORT. <code>ssl</code> will be added if
+                  you set sslCert and sslKey.
+                  Use <option>defaultServer</option> to append <code>default_server</code>.
+                '';
+                type = types.string;
+              };
+              defaultServer = mkOption {
+                default = false;
+                type = types.bool;
+                description = ''
+                  Set to true if this server should be the default server.
+                '';
+              };
+              sslCert = mkOption {
+                type = types.string;
+                description = "ssl cert";
+                default = "";
+              };
+              sslKey = mkOption {
+                type = types.string;
+                description = "ssl key";
+                default = "";
+              };
+              errorLog = mkOption {
+                type = types.string;
+                default = "";
+              };
+              accessLog = mkOption {
+                type = types.string;
+                default = "";
+              };
+              preConfig = mkOption {
+                type = types.lines;
+                default = "";
+                description = ''
+                  Configuration which should be put first in server { .. } section.
+                  Use this for logfile declaration
+                '';
+              };
+              config = mkOption {
+                description = ''
+                  contents of this server section
+                '';
+                type = types.lines;
+                default = "";
+              };
+            };
+          }
+        ));
+      };
+
       stateDir = mkOption {
         default = "/var/spool/nginx";
         description = "
@@ -89,6 +156,36 @@ in
   config = mkIf cfg.enable {
     # TODO: test user supplied config file pases syntax test
 
+    environment.systemPackages = [ nginx ];
+
+    services.nginx.httpConfig =
+      concatMapStrings (server:
+        let defaultServer = optionalString server.defaultServer "default_server";
+            accessLog = optionalString (server.accessLog != "")  "error_log ${errorLog}";
+            errorLog = optionalString (server.errorLog != "")    "access_log ${accessLog}";
+            listen =
+              if server.sslCert != "" && server.sslKey != ""
+              then ''
+                listen ${server.listen} ssl ${defaultServer};
+                ssl_certificate     ${server.sslCert};
+                ssl_certificate_key ${server.sslKey};
+                ssl_protocols       TLSv1 TLSv1.1 TLSv1.2;
+                ssl_ciphers         HIGH:!aNULL:!MD5;
+              '' else ''
+                listen ${server.listen} ${defaultServer};
+              '';
+        in ''
+        server {
+          ${listen}
+          server_name = ${concatStringsSep " " server.server_name};
+          ${accessLog}
+          ${errorLog}
+          ${server.preConfig}
+
+          ${server.config}
+        }
+      '') (attrValues cfg.http.servers);
+
     systemd.services.nginx = {
       description = "Nginx Web Server";
       after = [ "network.target" ];
