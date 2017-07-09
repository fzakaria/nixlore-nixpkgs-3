From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/auditd: init at 2.7.6 #27261
Date: Sun, 09 Jul 2017 15:39:09 +0000
Message-ID: <27261.patch.59c0d168bb66@nixpkgs.nixlore.dev>
In-Reply-To: <27261@nixpkgs.nixlore.dev>
References: <27261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27261/commits/59c0d168bb6600bc0ad3ecc7d0a1e1016fc2fad1
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

types.bool because there is nothing enum in it
---
 nixos/modules/security/auditd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 997144b78b4e..5b9d1ee0accb 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -8,7 +8,7 @@ in {
   options = {
     security.auditd = {
       enable = mkOption {
-        type        = types.enum [ false true ];
+        type        = types.bool;
         default     = false;
         description = ''
           Whether to enable the Linux Audit daemon.
