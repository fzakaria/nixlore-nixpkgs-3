From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tor: better example for hidden service path
Date: Wed, 09 Aug 2017 17:19:25 +0000
Message-ID: <28081.patch.7e99abb95922@nixpkgs.nixlore.dev>
In-Reply-To: <28081@nixpkgs.nixlore.dev>
References: <28081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28081/commits/7e99abb95922b90725dd6a642b09566e137fb65e
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a path below /var/lib/tor is usually used for hidden services
---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 9c9841131bf6..3f1450ebfbd7 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -381,7 +381,7 @@ in
         }));
         default = {};
         example = {
-          "/path/to/hidden/service/dir/" = {
+          "/var/lib/tor/webserver" = {
             hiddenServicePorts = [ { virtualPort = 80; } ];
           };
         };
