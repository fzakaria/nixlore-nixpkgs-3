From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] s6-portable-utils: setting of config flags
Date: Sun, 05 Mar 2017 22:40:17 +0000
Message-ID: <23543.patch.384bc23beef5@nixpkgs.nixlore.dev>
In-Reply-To: <23543@nixpkgs.nixlore.dev>
References: <23543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23543/commits/384bc23beef5da1754f51e292821812a99892745
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/s6-portable-utils/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/s6-portable-utils/default.nix b/pkgs/tools/misc/s6-portable-utils/default.nix
index d227c86466d6..06ea8a406f91 100644
--- a/pkgs/tools/misc/s6-portable-utils/default.nix
+++ b/pkgs/tools/misc/s6-portable-utils/default.nix
@@ -21,18 +21,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = []
     ++ optional stdenv.isDarwin gcc;
   
-    #preConfigure = ''
-    #substituteInPlace configure \
-    # "${cross}" " "
-    # '';
-
-      # configureFlags = [
-        #"--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
-        #"--with-include=${skalibs}/include"
-        #"--with-lib=${skalibs}/lib"
-        #"--with-dynlib=${skalibs}/lib"
-        #]
-        #++ (optional stdenv.isDarwin "--target=${stdenv.system}")
+  configureFlags = [
+    #"--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
+    #"--with-include=${skalibs}/include"
+     "--with-lib=${skalibs}/lib"
+     "--with-dynlib=${skalibs}/lib"
+        ];
+        
   
   meta = {
     homepage = http://www.skarnet.org/software/s6-portable-utils/;
