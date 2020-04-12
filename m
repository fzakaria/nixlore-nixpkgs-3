From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] fix gdk pixbuf module file env
Date: Sun, 12 Apr 2020 20:51:00 +0000
Message-ID: <85103.patch.78cbe774a84c@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/78cbe774a84c12abf922885c33a2674c797db017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 9232b612b8b8..a11a33a7cd87 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GDK_PIXBUF_MODULE_FILE = "%out%/lib/${gdk-pixbuf.moduleDir}/loaders.cache";
+      GDK_PIXBUF_MODULE_FILE = "%out%/${gdk-pixbuf.moduleDir}/loaders.cache";
       GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
     };
   };
