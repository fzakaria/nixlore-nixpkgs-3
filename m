From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgrey: add types to service
Date: Fri, 09 Sep 2016 01:38:29 +0000
Message-ID: <18452.patch.5fa7cf9f9776@nixpkgs.nixlore.dev>
In-Reply-To: <18452@nixpkgs.nixlore.dev>
References: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452/commits/5fa7cf9f9776a429aeae0281a1947f55170573d2
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postgrey.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postgrey.nix b/nixos/modules/services/mail/postgrey.nix
index 5332939a859d..0db631868cc7 100644
--- a/nixos/modules/services/mail/postgrey.nix
+++ b/nixos/modules/services/mail/postgrey.nix
@@ -7,21 +7,25 @@ with lib; let
 in {
 
   options = {
-    services.postgrey = {
+    services.postgrey = with types; {
       enable = mkOption {
+        type = bool;
         default = false;
         description = "Whether to run the Postgrey daemon";
       };
       inetAddr = mkOption {
+        type = nullOr string;
         default = null;
         example = "127.0.0.1";
         description = "The inet address to bind to. If none given, bind to /var/run/postgrey.sock";
       };
       inetPort = mkOption {
+        type = int;
         default = 10030;
         description = "The tcp port to bind to";
       };
       greylistText = mkOption {
+        type = string;
         default = "Greylisted for %%s seconds";
         description = "Response status text for greylisted messages";
       };
