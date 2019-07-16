From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/ldap: users.ldap requires services.nscd
Date: Tue, 16 Jul 2019 21:22:11 +0000
Message-ID: <64951.patch.e7423d6a3f13@nixpkgs.nixlore.dev>
In-Reply-To: <64951@nixpkgs.nixlore.dev>
References: <64951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64951/commits/e7423d6a3f13b5ed2d027dae640d608aae5dfc09
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without nscd, most programs won't have the LDAP NSS modules on their
LD_LIBRARY_PATH and so will fail all LDAP lookups.
---
 nixos/modules/config/ldap.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index d11fef3b27ef..44689cbae932 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -224,6 +224,14 @@ in
 
   config = mkIf cfg.enable {
 
+    assertions = [{
+      assertion = config.services.nscd.enable;
+      message = ''
+        `users.ldap.enable = true` requires `services.nscd.enable = true`
+        (otherwise most programs won't be able to find the LDAP NSS module)
+      '';
+    }];
+
     environment.etc = optional (!cfg.daemon.enable) ldapConfig;
 
     system.activationScripts = mkIf (!cfg.daemon.enable) {
