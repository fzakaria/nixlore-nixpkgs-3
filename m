From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add support to postfix service for regexp-based alias files
Date: Fri, 14 Aug 2015 02:07:35 +0000
Message-ID: <9242.patch.1e3fc95440f8@nixpkgs.nixlore.dev>
In-Reply-To: <9242@nixpkgs.nixlore.dev>
References: <9242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9242/commits/1e3fc95440f8b7909962c8fcae801a4a9ea860f6
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 29e0cf7a8829..61af33918f08 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -58,7 +58,7 @@ let
         else
           "[" + cfg.relayHost + "]"}
 
-      alias_maps = hash:/var/postfix/conf/aliases
+      alias_maps = ${cfg.aliasMapType}:/var/postfix/conf/aliases
 
       mail_spool_directory = /var/spool/mail/
 
@@ -124,12 +124,16 @@ let
     ${cfg.extraMasterConf}
   '';
 
+  aliasSelector = s:
+    if cfg.aliasMapType == "hash" then s + ":"
+    else "/^" + s + "$/";
+
   aliases =
     optionalString (cfg.postmasterAlias != "") ''
-      postmaster: ${cfg.postmasterAlias}
+      ${aliasSelector "postmaster"} ${cfg.postmasterAlias}
     ''
     + optionalString (cfg.rootAlias != "") ''
-      root: ${cfg.rootAlias}
+      ${aliasSelector "root"} ${cfg.rootAlias}
     ''
     + cfg.extraAliases
   ;
@@ -269,6 +273,14 @@ in
         ";
       };
 
+      aliasMapType = mkOption {
+        default = "hash";
+        type = lib.types.enum [ "hash" "regexp" ];
+        description = "
+          The type of alias map file to use.
+        ";
+      };
+
       extraConfig = mkOption {
         default = "";
         description = "
@@ -388,7 +400,9 @@ in
           ln -sf ${mainCfFile} /var/postfix/conf/main.cf
           ln -sf ${masterCfFile} /var/postfix/conf/master.cf
 
-          ${pkgs.postfix}/sbin/postalias -c /var/postfix/conf /var/postfix/conf/aliases
+          ${optionalString (cfg.aliasMapType == "hash") ''
+            ${pkgs.postfix}/sbin/postalias -c /var/postfix/conf /var/postfix/conf/aliases
+          ''}
           ${pkgs.postfix}/sbin/postmap -c /var/postfix/conf /var/postfix/conf/virtual
 
           ${pkgs.postfix}/sbin/postfix -c /var/postfix/conf start
