From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: add extraInit option
Date: Sat, 29 Nov 2014 20:51:45 +0000
Message-ID: <5183.patch.0fef068aff54@nixpkgs.nixlore.dev>
In-Reply-To: <5183@nixpkgs.nixlore.dev>
References: <5183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5183/commits/0fef068aff54f7d5988c4f4f6c367193af127aac
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 8f75bd8ab5d0..125d1b71c587 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -276,6 +276,13 @@ in
         ";
       };
 
+      extraInit = mkOption {
+        default = "";
+        description = "
+          Extra lines to be added verbatim to the preStart postfix script.
+        ";
+      };
+
       sslCert = mkOption {
         default = "";
         description = "SSL certificate to use.";
@@ -392,6 +399,7 @@ in
             ${pkgs.postfix}/sbin/postmap -c /var/postfix/conf /var/postfix/conf/virtual
 
             ${pkgs.postfix}/sbin/postfix -c /var/postfix/conf start
+            ${cfg.extraInit}
           '';
 
         preStop = ''
