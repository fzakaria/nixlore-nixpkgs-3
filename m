From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] websockify module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:26 +0000
Message-ID: <18526.patch.71e52e1e5d0a@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/71e52e1e5d0a107384b75b6dc5a97dcc51005c0d
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/websockify.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/websockify.nix b/nixos/modules/services/networking/websockify.nix
index 4b76350ecf8a..5668d5fa6342 100644
--- a/nixos/modules/services/networking/websockify.nix
+++ b/nixos/modules/services/networking/websockify.nix
@@ -5,13 +5,7 @@ with lib;
 let cfg = config.services.networking.websockify; in {
   options = {
     services.networking.websockify = {
-      enable = mkOption {  
-        description = "Whether to enable websockify to forward websocket connections to TCP connections.";
-
-        default = false;   
-
-        type = types.bool; 
-      };
+      enable = mkEnableOption "websockify to forward websocket connections to TCP connections";
 
       sslCert = mkOption {
         description = "Path to the SSL certificate.";
