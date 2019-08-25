From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] environment.etc change type: ldap.nix
Date: Sun, 25 Aug 2019 18:41:04 +0000
Message-ID: <67458.patch.7fbb47e0ec9d@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/7fbb47e0ec9d1db4797e684827f77506b1e5ccb6
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldap.nix | 37 +++++++++++++++--------------------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index e008497a2a6e..6db04672cca2 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -7,26 +7,6 @@ let
 
   cfg = config.users.ldap;
 
-  # Careful: OpenLDAP seems to be very picky about the indentation of
-  # this file.  Directives HAVE to start in the first column!
-  ldapConfig = {
-    target = "ldap.conf";
-    source = writeText "ldap.conf" ''
-      uri ${config.users.ldap.server}
-      base ${config.users.ldap.base}
-      timelimit ${toString config.users.ldap.timeLimit}
-      bind_timelimit ${toString config.users.ldap.bind.timeLimit}
-      bind_policy ${config.users.ldap.bind.policy}
-      ${optionalString config.users.ldap.useTLS ''
-        ssl start_tls
-      ''}
-      ${optionalString (config.users.ldap.bind.distinguishedName != "") ''
-        binddn ${config.users.ldap.bind.distinguishedName}
-      ''}
-      ${optionalString (cfg.extraConfig != "") cfg.extraConfig }
-    '';
-  };
-
   nslcdConfig = writeText "nslcd.conf" ''
     uid nslcd
     gid nslcd
@@ -224,7 +204,22 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.etc = optional (!cfg.daemon.enable) ldapConfig;
+    # Careful: OpenLDAP seems to be very picky about the indentation of
+    # this file.  Directives HAVE to start in the first column!
+    environment.etc."ldap.conf".text = mkIf (!cfg.daemon.enable) ''
+      uri ${config.users.ldap.server}
+      base ${config.users.ldap.base}
+      timelimit ${toString config.users.ldap.timeLimit}
+      bind_timelimit ${toString config.users.ldap.bind.timeLimit}
+      bind_policy ${config.users.ldap.bind.policy}
+      ${optionalString config.users.ldap.useTLS ''
+        ssl start_tls
+      ''}
+      ${optionalString (config.users.ldap.bind.distinguishedName != "") ''
+        binddn ${config.users.ldap.bind.distinguishedName}
+      ''}
+      ${optionalString (cfg.extraConfig != "") cfg.extraConfig }
+    '';
 
     system.activationScripts = mkIf (!cfg.daemon.enable) {
       ldap = stringAfter [ "etc" "groups" "users" ] ''
