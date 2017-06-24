From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formatting nitpicks
Date: Sat, 24 Jun 2017 15:42:44 +0000
Message-ID: <26821.patch.2469c4d6de98@nixpkgs.nixlore.dev>
In-Reply-To: <26821@nixpkgs.nixlore.dev>
References: <26821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26821/commits/2469c4d6de9847a17eebbfb0b6d4ca709a9fa9b1
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailhog.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
index aeed5dc5a0cc..206fb50d31a2 100644
--- a/nixos/modules/services/mail/mailhog.nix
+++ b/nixos/modules/services/mail/mailhog.nix
@@ -24,14 +24,12 @@ in {
 
   config = mkIf cfg.enable {
 
-    users.extraUsers.mailhog =
-    {
+    users.extraUsers.mailhog = {
       name = cfg.user;
       description = "MailHog service user";
     };
 
-    systemd.services.mailhog =
-    {
+    systemd.services.mailhog = {
       description = "MailHog service";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
