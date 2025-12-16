From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nixos/freescout: fix unbounded regex in nginx config
Date: Tue, 16 Dec 2025 21:41:47 +0000
Message-ID: <471466.patch.c2fbd9d318b4@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/c2fbd9d318b4266f392cea61e95f2c9679a7bbff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freescout.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
index e73f0d51d656..ff1291c1069f 100644
--- a/nixos/modules/services/web-apps/freescout.nix
+++ b/nixos/modules/services/web-apps/freescout.nix
@@ -470,7 +470,7 @@ in
               add_header Cache-Control "public, must-revalidate";
             '';
 
-            "~ /\\.".extraConfig = ''
+            "~ ^/\\.".extraConfig = ''
               deny all;
             '';
             "^~ /(css|js)/builds/".root = "${cachedir}/public/";
