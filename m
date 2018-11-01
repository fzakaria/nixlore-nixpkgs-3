From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restya-board: 0.6 -> 0.6.6
Date: Thu, 01 Nov 2018 22:45:22 +0000
Message-ID: <49618.patch.5b300abbe4fe@nixpkgs.nixlore.dev>
In-Reply-To: <49618@nixpkgs.nixlore.dev>
References: <49618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49618/commits/5b300abbe4feb217c0781efa416e6f3cbcba220e
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/restya-board/default.nix       |  7 +++----
 .../web-apps/restya-board/fix_request-uri.patch      | 12 ------------
 2 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/restya-board/fix_request-uri.patch

diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
index 946606e37013..de360c8e574e 100644
--- a/pkgs/servers/web-apps/restya-board/default.nix
+++ b/pkgs/servers/web-apps/restya-board/default.nix
@@ -15,12 +15,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "rstya-board-${version}";
-  version = "0.6";
+  name = "restya-board-${version}";
+  version = "0.6.6";
 
   src = fetchurl {
     url = "https://github.com/RestyaPlatform/board/releases/download/v${version}/board-v${version}.zip";
-    sha256 = "1js8c69qmga7bikp66fqhch3n2vw49918z32q88lz3havqzai8gd";
+    sha256 = "0qx0bsl99hyag8n4kvv3rcs103gwc0ibnyn5sa4m1fvasg7zhpi3";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     unzip -d $out $src
 
     cd $out
-    patch -p1 < ${./fix_request-uri.patch}
 
     chmod +x $out/server/php/shell/*.sh
 
diff --git a/pkgs/servers/web-apps/restya-board/fix_request-uri.patch b/pkgs/servers/web-apps/restya-board/fix_request-uri.patch
deleted file mode 100644
index 9b96756e8299..000000000000
--- a/pkgs/servers/web-apps/restya-board/fix_request-uri.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/server/php/R/r.php b/server/php/R/r.php
---- a/server/php/R/r.php
-+++ b/server/php/R/r.php
-@@ -18,7 +18,7 @@ $r_debug = '';
- $authUser = $client = $form = array();
- $_server_protocol = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] != 'off') ? 'https' : 'http';
- $_server_domain_url = $_server_protocol . '://' . $_SERVER['HTTP_HOST']; // http://localhost
--header('x-response-url:' . $_SERVER[REQUEST_URI]);
-+header('x-response-url:' . $_SERVER['REQUEST_URI']);
- header('Access-Control-Allow-Origin: *');
- header('Access-Control-Allow-Methods: *');
- require_once '../config.inc.php';
