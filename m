From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/ldap: use `cfg` instead of config.users.ldap
Date: Tue, 16 Jul 2019 21:22:10 +0000
Message-ID: <64951.patch.9b242c846dd2@nixpkgs.nixlore.dev>
In-Reply-To: <64951@nixpkgs.nixlore.dev>
References: <64951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64951/commits/9b242c846dd280277be7995885a3ea63ad94683c
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the module was written with the shorter style, but ldapConfig
was not. This patch just makes the module internally consistent.
---
 nixos/modules/config/ldap.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index e008497a2a6e..d11fef3b27ef 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -12,16 +12,16 @@ let
   ldapConfig = {
     target = "ldap.conf";
     source = writeText "ldap.conf" ''
-      uri ${config.users.ldap.server}
-      base ${config.users.ldap.base}
-      timelimit ${toString config.users.ldap.timeLimit}
-      bind_timelimit ${toString config.users.ldap.bind.timeLimit}
-      bind_policy ${config.users.ldap.bind.policy}
-      ${optionalString config.users.ldap.useTLS ''
+      uri ${cfg.server}
+      base ${cfg.base}
+      timelimit ${toString cfg.timeLimit}
+      bind_timelimit ${toString cfg.bind.timeLimit}
+      bind_policy ${cfg.bind.policy}
+      ${optionalString cfg.useTLS ''
         ssl start_tls
       ''}
-      ${optionalString (config.users.ldap.bind.distinguishedName != "") ''
-        binddn ${config.users.ldap.bind.distinguishedName}
+      ${optionalString (cfg.bind.distinguishedName != "") ''
+        binddn ${cfg.bind.distinguishedName}
       ''}
       ${optionalString (cfg.extraConfig != "") cfg.extraConfig }
     '';
