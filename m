From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-wide: fix errors and warning related to loaOf deprecation
Date: Tue, 07 Jan 2020 05:18:17 +0000
Message-ID: <77177.patch.2a31a6a412b7@nixpkgs.nixlore.dev>
In-Reply-To: <77177@nixpkgs.nixlore.dev>
References: <77177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77177/commits/2a31a6a412b77f6bf1aa44d1a8d344d3ccf8b617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix       |  2 +-
 nixos/modules/services/mail/opendkim.nix      |  2 +-
 nixos/modules/services/mail/postfix.nix       |  4 ++--
 nixos/modules/services/networking/quassel.nix | 16 ++++++++++------
 4 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 0be60d8ff767..b5ed2c594f77 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -334,7 +334,7 @@ in
     } // optionalAttrs (cfg.group == "dovecot2") {
       dovecot2.gid = config.ids.gids.dovecot2;
     } // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
-      ${cfg.mailgroup} = { };
+      ${cfg.mailGroup} = { };
     };
 
     environment.etc."dovecot/modules".source = modulesDir;
diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index f9a0c06c287c..eb6a426684d4 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -99,7 +99,7 @@ in {
     };
 
     users.groups = optionalAttrs (cfg.group == "opendkim") {
-      opendkimgid = config.ids.gids.opendkim;
+      opendkim.gid = config.ids.gids.opendkim;
     };
 
     environment.systemPackages = [ pkgs.opendkim ];
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 654d0cfed700..d7378821440d 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -665,9 +665,9 @@ in
 
       users.groups =
         optionalAttrs (group == "postfix")
-        { group.gid = config.ids.gids.postfix;
+        { ${group}.gid = config.ids.gids.postfix;
         }
-        ++ optionalAttrs (setgidGroup == "postdrop")
+        // optionalAttrs (setgidGroup == "postdrop")
         { ${setgidGroup}.gid = config.ids.gids.postdrop;
         };
 
diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
index b495b3948fb5..52ecd90b7c69 100644
--- a/nixos/modules/services/networking/quassel.nix
+++ b/nixos/modules/services/networking/quassel.nix
@@ -92,17 +92,21 @@ in
         message = "Quassel needs a certificate file in order to require SSL";
       }];
 
-    users.users = mkIf (cfg.user == null) [
-      { name = "quassel";
+    users.users = optionalAttrs (cfg.user == null) {
+      quassel = {
+        name = "quassel";
         description = "Quassel IRC client daemon";
         group = "quassel";
         uid = config.ids.uids.quassel;
-      }];
+      };
+    };
 
-    users.groups = mkIf (cfg.user == null) [
-      { name = "quassel";
+    users.groups = optionalAttrs (cfg.user == null) {
+      quassel = {
+        name = "quassel";
         gid = config.ids.gids.quassel;
-      }];
+      };
+    };
 
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' - ${user} - - -"
