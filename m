From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: enableSSL description: clarify that HTTP is disabled; #25533
Date: Mon, 08 May 2017 01:31:16 +0000
Message-ID: <25604.patch.9a9222cbf91f@nixpkgs.nixlore.dev>
In-Reply-To: <25604@nixpkgs.nixlore.dev>
References: <25604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25604/commits/9a9222cbf91f016d2ad2a7df6ab8dc022ceb4914
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index c0ea645b3dfe..cdb8655aa227 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -59,7 +59,11 @@ with lib;
     enableSSL = mkOption {
       type = types.bool;
       default = false;
-      description = "Whether to enable SSL (https) support.";
+      description = ''
+        Whether to enable SSL (https) support.  This disables non-SSL (http);
+        consider using forceSSL or extraConfig = "listen 80; listen [::]:80;"
+        to also support standard http on port 80 via redirects or as an
+        alternative.  '';
     };
 
     forceSSL = mkOption {
