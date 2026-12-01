From: "abanksss" <25509383+abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/freshrss: make OIDC settings configurable
Date: Tue, 01 Dec 2026 06:25:58 +0000
Message-ID: <595963.patch.8ab29ca6f057@nixpkgs.nixlore.dev>
In-Reply-To: <595963@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963/commits/8ab29ca6f05729b63b76f541ea9c000f30bd84f1
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 31 +++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 707525ae8301..0042ea332013 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -242,6 +242,27 @@ in
         type = types.path;
         description = "File containing the OIDC encryption passphrase.";
       };
+
+      remoteUserClaim = mkOption {
+        type = types.str;
+        default = "preferred_username";
+        description = "OIDC claim used as the FreshRSS username.";
+      };
+
+      scopes = mkOption {
+        type = types.listOf types.str;
+        default = [
+          "openid"
+          "profile"
+        ];
+        description = "OIDC scopes requested from the identity provider.";
+      };
+
+      trustForwardedHeaders = mkEnableOption ''
+        trusting the X-Forwarded-Host and X-Forwarded-Proto headers for OIDC.
+        Enable only when FreshRSS is exclusively accessible through a trusted
+        reverse proxy that sets these headers
+      '';
     };
   };
 
@@ -345,7 +366,7 @@ in
         ]
         ++ optional (cfg.authType == "oidc") {
           name = "auth_openidc";
-          path = "${pkgs.mod_auth_openidc}/modules/mod_auth_openidc.so";
+          path = "${pkgs.apacheHttpdPackages.mod_auth_openidc}/modules/mod_auth_openidc.so";
         };
 
         virtualHosts.${cfg.virtualHost} = {
@@ -388,9 +409,11 @@ in
             OIDCCryptoPassphrase "exec:${pkgs.coreutils}/bin/cat /run/credentials/httpd.service/freshrss-oidc-crypto"
             OIDCRedirectURI /i/oidc/
             OIDCDefaultURL /i/
-            OIDCRemoteUserClaim preferred_username
-            OIDCScope "openid profile"
-            OIDCXForwardedHeaders X-Forwarded-Host X-Forwarded-Proto
+            OIDCRemoteUserClaim "${cfg.oidc.remoteUserClaim}"
+            OIDCScope "${concatStringsSep " " cfg.oidc.scopes}"
+            ${optionalString cfg.oidc.trustForwardedHeaders ''
+              OIDCXForwardedHeaders X-Forwarded-Host X-Forwarded-Proto
+            ''}
           '';
         };
       };
