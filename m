From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/60] nixos/taskserver: Introduce a new fqdn option
Date: Tue, 05 Apr 2016 17:20:13 +0000
Message-ID: <14476.patch.77d7545fac31@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/77d7545fac317e76a04d631c6565d2ef60c5c4d5
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using just the host for the common name *and* for listening on the port
is quite a bad idea if you want to listen on something like :: or an
internal IP address which is proxied/tunneled to the outside.

Hence this separates host and fqdn.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index ba52f2d4cd83..7e67f2f62320 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -198,7 +198,7 @@ in {
           type = types.str;
           default = "localhost";
           description = ''
-            The address (IPv4, IPv6 or DNS) of the Taskserver.
+            The address (IPv4, IPv6 or DNS) to listen on.
           '';
         };
 
@@ -210,6 +210,14 @@ in {
           '';
         };
 
+        fqdn = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = ''
+            The fully qualified domain name of this server.
+          '';
+        };
+
         cert = mkOption {
           type = types.nullOr types.path;
           default = null;
@@ -284,7 +292,7 @@ in {
             --outfile "${cfg.dataDir}/keys/ca.key"
           ${pkgs.gnutls}/bin/certtool -s \
             --template "${pkgs.writeText "taskserver-ca.template" ''
-              cn = ${cfg.server.host}
+              cn = ${cfg.server.fqdn}
               cert_signing_key
               ca
             ''}" \
@@ -302,7 +310,7 @@ in {
 
           ${pkgs.gnutls}/bin/certtool -s \
             --template "${pkgs.writeText "taskserver-cert.template" ''
-              cn = ${cfg.server.host}
+              cn = ${cfg.server.fqdn}
               tls_www_server
               encryption_key
               signing_key
