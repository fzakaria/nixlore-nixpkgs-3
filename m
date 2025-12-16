From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] nixos/nextcloud: fix unbounded regex match
Date: Tue, 16 Dec 2025 21:41:43 +0000
Message-ID: <471466.patch.832844d94c92@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/832844d94c9290d1f6d72fca9bf090c93d4853c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gixy.io/plugins/unanchored_regex/
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7b062969b05d..6137689168e7 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1724,7 +1724,7 @@ in
                 return 404;
               '';
             };
-            "~ \\.php(?:$|/)" = {
+            "~ ^/.*\\.php(?:$|/)" = {
               priority = 500;
               extraConfig = ''
                 # legacy support (i.e. static files and directories in cfg.package)
