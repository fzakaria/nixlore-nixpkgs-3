From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ldap: factor out common configuration options
Date: Tue, 16 Jul 2019 21:22:13 +0000
Message-ID: <64951.patch.1df8c0745a56@nixpkgs.nixlore.dev>
In-Reply-To: <64951@nixpkgs.nixlore.dev>
References: <64951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64951/commits/1df8c0745a567c9ab72793e6d5091469538982f9
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the generated config file is the same whether you're using the
daemon or not.
---
 nixos/modules/config/ldap.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index b2c6006c5297..323498fe0e06 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -7,38 +7,37 @@ let
 
   cfg = config.users.ldap;
 
+  commonConfig = ''
+    uri ${cfg.server}
+    base ${cfg.base}
+    timelimit ${toString cfg.timeLimit}
+    bind_timelimit ${toString cfg.bind.timeLimit}
+    ${optionalString (cfg.bind.distinguishedName != "") ''
+      binddn ${cfg.bind.distinguishedName}
+    ''}
+  '';
+
   # Careful: OpenLDAP seems to be very picky about the indentation of
   # this file.  Directives HAVE to start in the first column!
   ldapConfig = {
     target = "ldap.conf";
     source = writeText "ldap.conf" ''
-      uri ${cfg.server}
-      base ${cfg.base}
-      timelimit ${toString cfg.timeLimit}
-      bind_timelimit ${toString cfg.bind.timeLimit}
       bind_policy ${cfg.bind.policy}
       ${optionalString cfg.useTLS ''
         ssl start_tls
       ''}
-      ${optionalString (cfg.bind.distinguishedName != "") ''
-        binddn ${cfg.bind.distinguishedName}
-      ''}
-      ${optionalString (cfg.extraConfig != "") cfg.extraConfig }
+      ${commonConfig}
+      ${cfg.extraConfig}
     '';
   };
 
   nslcdConfig = writeText "nslcd.conf" ''
     uid nslcd
     gid nslcd
-    uri ${cfg.server}
-    base ${cfg.base}
-    timelimit ${toString cfg.timeLimit}
-    bind_timelimit ${toString cfg.bind.timeLimit}
-    ${optionalString (cfg.bind.distinguishedName != "")
-      "binddn ${cfg.bind.distinguishedName}" }
     ${optionalString (cfg.daemon.rootpwmoddn != "")
       "rootpwmoddn ${cfg.daemon.rootpwmoddn}" }
-    ${optionalString (cfg.daemon.extraConfig != "") cfg.daemon.extraConfig }
+    ${commonConfig}
+    ${cfg.daemon.extraConfig}
   '';
 
   # nslcd normally reads configuration from /etc/nslcd.conf.
