From: "evujumenuk" <evujumenuk@mailinator.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wireguard: remove "table" option from example
Date: Fri, 04 Aug 2017 16:33:07 +0000
Message-ID: <27939.patch.6070d91e93c2@nixpkgs.nixlore.dev>
In-Reply-To: <27939@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939/commits/6070d91e93c29dc53a2d71c7a9505255f1a48459
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most users will be served well by the default "table" setting ("main").
---
 nixos/modules/services/networking/wireguard.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index f76909af4caa..5aa4f13d4529 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -250,8 +250,7 @@ in
             peers = [
               { allowedIPs = [ "192.168.20.1/32" ];
                 publicKey  = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
-                endpoint   = "demo.wireguard.io:12913";
-                table      = "42"; }
+                endpoint   = "demo.wireguard.io:12913"; }
             ];
           };
         };
