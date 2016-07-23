From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix #9759 SSMTP sendmail wrapper - cfg instead of full path
Date: Sat, 23 Jul 2016 16:01:35 +0000
Message-ID: <17206.patch.bb528e714d67@nixpkgs.nixlore.dev>
In-Reply-To: <17206@nixpkgs.nixlore.dev>
References: <17206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17206/commits/bb528e714d677f619db732fc66795bf0f6375204
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssmtp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
index ee5ac02d1316..f5d1873cc5c8 100644
--- a/nixos/modules/programs/ssmtp.nix
+++ b/nixos/modules/programs/ssmtp.nix
@@ -129,7 +129,7 @@ in
 
     environment.systemPackages = [pkgs.ssmtp];
     
-    services.mail.sendmailSetuidWrapper = mkIf networking.defaultMailServer.setSendmail {
+    services.mail.sendmailSetuidWrapper = mkIf cfg.setSendmail {
       program = "sendmail";
       source = "${pkgs.ssmtp}/bin/sendmail";
       setuid = false;
