From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] nixos/grav: fix unanchored regex in nginx config
Date: Tue, 16 Dec 2025 21:41:50 +0000
Message-ID: <471466.patch.9de04220cb01@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/9de04220cb018bbb867a178d1b41e94fbd8968e2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grav.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
index 671fd60737b0..02b8c157eb9b 100644
--- a/nixos/modules/services/web-apps/grav.nix
+++ b/nixos/modules/services/web-apps/grav.nix
@@ -217,7 +217,7 @@ in
             };
 
             # deny access to specific files in the root folder
-            "~ /(LICENSE\\.txt|composer\\.lock|composer\\.json|nginx\\.conf|web\\.config|htaccess\\.txt|\\.htaccess)" =
+            "~ ^/(LICENSE\\.txt|composer\\.lock|composer\\.json|nginx\\.conf|web\\.config|htaccess\\.txt|\\.htaccess)" =
               {
                 priority = 300;
                 extraConfig = ''
@@ -226,7 +226,7 @@ in
               };
 
             # deny all files and folder beginning with a dot (hidden files & folders)
-            "~ (^|/)\\." = {
+            "~ ^/?\\." = {
               priority = 300;
               extraConfig = ''
                 return 403;
