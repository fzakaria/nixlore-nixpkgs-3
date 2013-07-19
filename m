From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <es@ertes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pari: Coding style.
Date: Fri, 19 Jul 2013 15:28:24 +0000
Message-ID: <769.patch.481116b5ed69@nixpkgs.nixlore.dev>
In-Reply-To: <769@nixpkgs.nixlore.dev>
References: <769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/769/commits/481116b5ed6930b4d22f4f2db399a522c7af7414
X-GitHub-Login: ertes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/pari/default.nix             | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
index 4b6ca161598c..5fda04fed4f3 100644
--- a/pkgs/applications/science/math/pari/default.nix
+++ b/pkgs/applications/science/math/pari/default.nix
@@ -1,24 +1,25 @@
-{ fetchurl, gmp, readline, stdenv }:
+{ stdenv, fetchurl, gmp, readline }:
 
 stdenv.mkDerivation rec {
-    name = "pari-2.5.4";
-    meta = {
-        description = "Computer algebra system for high-performance number theory computations";
-        homepage    = "http://pari.math.u-bordeaux.fr/";
-        license     = "GPLv2+";
-        maintainers = with stdenv.lib.maintainers; [ertes raskin];
-        platforms   = stdenv.lib.platforms.linux;
-    };
+  name = "pari-2.5.4";
 
-    src = fetchurl {
-        url = "http://pari.math.u-bordeaux.fr/pub/pari/unix/${name}.tar.gz";
-        sha256 = "0gpsj5n8d1gyl7nq2y915sscs3d334ryrv8qgjdwqf3cr95f2dwz";
-    };
+  src = fetchurl {
+    url = "http://pari.math.u-bordeaux.fr/pub/pari/unix/${name}.tar.gz";
+    sha256 = "0gpsj5n8d1gyl7nq2y915sscs3d334ryrv8qgjdwqf3cr95f2dwz";
+  };
 
-    buildInputs = [gmp readline];
+  buildInputs = [gmp readline];
 
-    configureScript = "./Configure";
-    configureFlags =
-        "--with-gmp=${gmp} " +
-        "--with-readline=${readline}";
+  configureScript = "./Configure";
+  configureFlags =
+    "--with-gmp=${gmp} " +
+    "--with-readline=${readline}";
+
+  meta = {
+    description = "Computer algebra system for high-performance number theory computations";
+    homepage    = "http://pari.math.u-bordeaux.fr/";
+    license     = "GPLv2+";
+    maintainers = with stdenv.lib.maintainers; [ertes raskin];
+    platforms   = stdenv.lib.platforms.linux;
+  };
 }
