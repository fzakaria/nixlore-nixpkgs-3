From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/ldap: separate daemon/non-daemon config
Date: Tue, 16 Jul 2019 21:22:12 +0000
Message-ID: <64951.patch.44d7bf3d7117@nixpkgs.nixlore.dev>
In-Reply-To: <64951@nixpkgs.nixlore.dev>
References: <64951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64951/commits/44d7bf3d7117ddd2cc17ca32a5a7ebdcfc99ce32
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of having a mkIf on pretty much every setting, divide the
settings into those which apply when nslcd is enabled, versus those
which apply when nslcd is disabled.

I find this easier to understand.
---
 nixos/modules/config/ldap.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index 44689cbae932..b2c6006c5297 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -222,8 +222,8 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-
+  config = mkIf cfg.enable (mkMerge [
+  {
     assertions = [{
       assertion = config.services.nscd.enable;
       message = ''
@@ -231,10 +231,14 @@ in
         (otherwise most programs won't be able to find the LDAP NSS module)
       '';
     }];
+  }
+
+  (mkIf (!cfg.daemon.enable) {
+    system.nssModules = [ nss_ldap ];
 
-    environment.etc = optional (!cfg.daemon.enable) ldapConfig;
+    environment.etc = ldapConfig;
 
-    system.activationScripts = mkIf (!cfg.daemon.enable) {
+    system.activationScripts = {
       ldap = stringAfter [ "etc" "groups" "users" ] ''
         if test -f "${cfg.bind.passwordFile}" ; then
           umask 0077
@@ -245,12 +249,12 @@ in
         fi
       '';
     };
+  })
 
-    system.nssModules = singleton (
-      if cfg.daemon.enable then nss_pam_ldapd else nss_ldap
-    );
+  (mkIf cfg.daemon.enable {
+    system.nssModules = [ nss_pam_ldapd ];
 
-    users = mkIf cfg.daemon.enable {
+    users = {
       groups.nslcd = {
         gid = config.ids.gids.nslcd;
       };
@@ -262,7 +266,7 @@ in
       };
     };
 
-    systemd.services = mkIf cfg.daemon.enable {
+    systemd.services = {
       nslcd = {
         wantedBy = [ "multi-user.target" ];
 
@@ -292,8 +296,9 @@ in
       };
 
     };
+  })
 
-  };
+  ]);
 
   imports =
     [ (mkRenamedOptionModule [ "users" "ldap" "bind" "password"] [ "users" "ldap" "bind" "passwordFile"])
