From: "Josef Kemetmueller" <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pythonPackages.shapely: Fix search for libc
Date: Sun, 03 Sep 2017 21:11:00 +0000
Message-ID: <28953.patch.df96c26e7509@nixpkgs.nixlore.dev>
In-Reply-To: <28953@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953/commits/df96c26e750992c96757889df889b89beced6599
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the search for libc's free method on both linux and
darwin.
---
 pkgs/top-level/python-packages.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb5aef27f135..d37c7bef7e1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21672,8 +21672,11 @@ in {
       export LANG="en_US.UTF-8";
     '';
 
-    patchPhase = ''
-      sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.so'])|" shapely/geos.py
+    patchPhase = let
+      libc = if stdenv.isDarwin then "libc.dylib" else "libc.so.6";
+    in ''
+      sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.${sharedLibraryExtension}'])|" shapely/geos.py
+      sed -i "s|free = load_dll('c').free|free = load_dll('c', fallbacks=['${stdenv.cc.libc}/lib/${libc}']).free|" shapely/geos.py
     '';
 
     # tests/test_voctorized fails because the vectorized extension is not
@@ -21684,6 +21687,7 @@ in {
 
     meta = {
       description = "Geometric objects, predicates, and operations";
+      maintainers = with maintainers; [ knedlsepp ];
       homepage = "https://pypi.python.org/pypi/Shapely/";
     };
   };
