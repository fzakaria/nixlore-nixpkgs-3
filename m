From: =?utf-8?q?Sebasti=C3=A1n_Bernardo_Galkin?= <paraseba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgis: use mkLibraryPath
Date: Sun, 15 May 2016 00:47:29 +0000
Message-ID: <15470.patch.4f1f9fa0e9b4@nixpkgs.nixlore.dev>
In-Reply-To: <15470@nixpkgs.nixlore.dev>
References: <15470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15470/commits/4f1f9fa0e9b42fda827b14e5841b0b75c1d282bf
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/postgis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/postgis/default.nix b/pkgs/development/libraries/postgis/default.nix
index 212d3d8af1e6..439def3eac81 100644
--- a/pkgs/development/libraries/postgis/default.nix
+++ b/pkgs/development/libraries/postgis/default.nix
@@ -91,7 +91,7 @@ in rec {
     builtInputs = [gdal json_c pkgconfig];
 
     # postgis config directory assumes /include /lib from the same root for json-c library
-    NIX_LDFLAGS="-L${json_c.out}/lib";
+    NIX_LDFLAGS = "-L${stdenv.lib.makeLibraryPath [json_c]}";
 
     dontDisableStatic = true;
     preConfigure = ''
