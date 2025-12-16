From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] nixos/pixelfed: fix unanchored regex in nginx config
Date: Tue, 16 Dec 2025 21:41:45 +0000
Message-ID: <471466.patch.b8d261a6cab3@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/b8d261a6cab3ee460ebf07dfac2e18fc324e57f2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pixelfed.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index a0c3971f0856..a4c667ac58f2 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -514,7 +514,7 @@ in
             fastcgi_pass unix:${config.services.phpfpm.pools.pixelfed.socket};
             fastcgi_index index.php;
           '';
-          locations."~ /\\.(?!well-known).*".extraConfig = ''
+          locations."~ /\\.(?!well-known).*$".extraConfig = ''
             deny all;
           '';
           extraConfig = ''
