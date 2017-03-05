From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] s6-portable-utils: removed cross, may be causing issue for Darwin
Date: Sun, 05 Mar 2017 22:40:16 +0000
Message-ID: <23543.patch.e18816ff6a11@nixpkgs.nixlore.dev>
In-Reply-To: <23543@nixpkgs.nixlore.dev>
References: <23543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23543/commits/e18816ff6a11db490ffb40fb575195602002b943
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/s6-portable-utils/default.nix | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/s6-portable-utils/default.nix b/pkgs/tools/misc/s6-portable-utils/default.nix
index d0855f24f3ac..d227c86466d6 100644
--- a/pkgs/tools/misc/s6-portable-utils/default.nix
+++ b/pkgs/tools/misc/s6-portable-utils/default.nix
@@ -21,19 +21,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = []
     ++ optional stdenv.isDarwin gcc;
   
-  preConfigure = ''
-    substituteInPlace configure \
-      "${cross}" " "
-      '';
+    #preConfigure = ''
+    #substituteInPlace configure \
+    # "${cross}" " "
+    # '';
 
-  configureFlags = [
-    "--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
-    "--with-include=${skalibs}/include"
-    "--with-lib=${skalibs}/lib"
-    "--with-dynlib=${skalibs}/lib"
-  ]
-  ++ (optional stdenv.isDarwin "--target=${stdenv.system}")
-  ;
+      # configureFlags = [
+        #"--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
+        #"--with-include=${skalibs}/include"
+        #"--with-lib=${skalibs}/lib"
+        #"--with-dynlib=${skalibs}/lib"
+        #]
+        #++ (optional stdenv.isDarwin "--target=${stdenv.system}")
+  
   meta = {
     homepage = http://www.skarnet.org/software/s6-portable-utils/;
     description = "A set of tiny general Unix utilities optimized for simplicity and small size";
