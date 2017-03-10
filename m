From: "Evan Danaher" <edanaher@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: enableACME should turn on SSL
Date: Fri, 10 Mar 2017 14:55:13 +0000
Message-ID: <23713.patch.067a82e53c55@nixpkgs.nixlore.dev>
In-Reply-To: <23713@nixpkgs.nixlore.dev>
References: <23713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23713/commits/067a82e53c5507b33580abca6fa25b54e47d6864
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, why are you using it?
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9e93e56b9c2c..b850ba97bff0 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -119,7 +119,7 @@ let
   vhosts = concatStringsSep "\n" (mapAttrsToList (vhostName: vhost:
       let
         serverName = vhost.serverName;
-        ssl = vhost.enableSSL || vhost.forceSSL;
+        ssl = vhost.enableSSL || vhost.forceSSL || vhost.enableACME;
         port = if vhost.port != null then vhost.port else (if ssl then 443 else 80);
         listenString = toString port + optionalString ssl " ssl http2"
           + optionalString vhost.default " default_server";
