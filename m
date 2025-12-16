From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/wordpress: fix unbounded regex in nginx
Date: Tue, 16 Dec 2025 21:41:53 +0000
Message-ID: <471466.patch.6ec37ebb6dc9@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/6ec37ebb6dc9eac5545615e5782fce04e518b3d9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 43119592e972..ca5a6c5a33ad 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -636,7 +636,7 @@ in
                 fastcgi_read_timeout 300;
               '';
             };
-            "~ /\\." = {
+            "~ /\\.[^/]+$" = {
               priority = 800;
               extraConfig = "deny all;";
             };
