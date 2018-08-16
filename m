From: "Calvin Loncaric" <marvinx03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: allow version 1.11 on Darwin
Date: Thu, 16 Aug 2018 22:39:28 +0000
Message-ID: <45162.patch.ebc528468156@nixpkgs.nixlore.dev>
In-Reply-To: <45162@nixpkgs.nixlore.dev>
References: <45162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45162/commits/ebc52846815619254ee32deefcaf519fef0d9ff6
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GDAL 1.11 derivation has been Linux-only for its entire life, but builds just fine on Mac.
---
 pkgs/development/libraries/gdal/gdal-1_11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdal/gdal-1_11.nix b/pkgs/development/libraries/gdal/gdal-1_11.nix
index 4d1cee5b9160..84d130c3865e 100644
--- a/pkgs/development/libraries/gdal/gdal-1_11.nix
+++ b/pkgs/development/libraries/gdal/gdal-1_11.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.gdal.org/;
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.marcweber ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
