From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot2: configure dhparams generation for ssl_dh
Date: Fri, 20 Apr 2018 22:36:59 +0000
Message-ID: <39288.patch.6ca0e553b1aa@nixpkgs.nixlore.dev>
In-Reply-To: <39288@nixpkgs.nixlore.dev>
References: <39288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39288/commits/6ca0e553b1aac08d6096db7533416b74169fced5
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With v2.3 you are required to provide ssl_dh=</path/to/dh.pem yourself.
---
 nixos/modules/services/mail/dovecot.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 543e732127a5..921b548fbb5c 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -24,6 +24,7 @@ let
     '' else ''
       ssl_cert = <${cfg.sslServerCert}
       ssl_key = <${cfg.sslServerKey}
+      ssl_dh = <${config.security.dhparams.path}/dovecot2.pem
       ${optionalString (!(isNull cfg.sslCACert)) ("ssl_ca = <" + cfg.sslCACert)}
       disable_plaintext_auth = yes
     '')
@@ -87,7 +88,7 @@ let
       }
 
       plugin {
-        quota_rule = *:storage=${cfg.quotaGlobalPerUser} 
+        quota_rule = *:storage=${cfg.quotaGlobalPerUser}
         quota = maildir:User quota # per virtual mail user quota # BUG/FIXME broken, we couldn't get this working
         quota_status_success = DUNNO
         quota_status_nouser = DUNNO
@@ -338,7 +339,8 @@ in
     systemd.services.dovecot2 = {
       description = "Dovecot IMAP/POP3 server";
 
-      after = [ "keys.target" "network.target" ];
+      after = [ "keys.target" "network.target" "dhparams-gen-dovecot2.service"];
+      requires = [ "dhparams-gen-dovecot2.service" ];
       wants = [ "keys.target" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ cfg.configFile ];
@@ -372,6 +374,13 @@ in
       '';
     };
 
+    security.dhparams = {
+      enable = true;
+      params = {
+        dovecot2 = 2048;
+      };
+    };
+
     environment.systemPackages = [ dovecotPkg ];
 
     assertions = [
