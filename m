From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 11:54:07 +0000
Message-ID: <19038.patch.4fa32eda8f43@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038/commits/4fa32eda8f4304246f52bbfafbd6c799699c6a44
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/audit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
index ebfe594d0c71..e655d7284f49 100644
--- a/nixos/modules/security/audit.nix
+++ b/nixos/modules/security/audit.nix
@@ -100,7 +100,7 @@ in {
   };
 
   config = {
-    systemd.services.audit = {
+    systemd.services.audit = mkIf cfg.enable {
       description = "Kernel Auditing";
       wantedBy = [ "basic.target" ];
 
