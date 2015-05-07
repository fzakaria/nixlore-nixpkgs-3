From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] librem: remove static library
Date: Thu, 07 May 2015 15:48:02 +0000
Message-ID: <7749.patch.594eeef80cca@nixpkgs.nixlore.dev>
In-Reply-To: <7749@nixpkgs.nixlore.dev>
References: <7749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7749/commits/594eeef80cca366df18377f1d763f8b228bd59f2
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librem/default.nix | 43 +++++++++++--------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/librem/default.nix b/pkgs/development/libraries/librem/default.nix
index 165e16a88238..99fba681900c 100644
--- a/pkgs/development/libraries/librem/default.nix
+++ b/pkgs/development/libraries/librem/default.nix
@@ -1,28 +1,33 @@
-{stdenv, fetchurl, zlib, openssl, libre}:
+{ stdenv, fetchurl, libre, openssl, zlib }:
+
 stdenv.mkDerivation rec {
-  version = "0.4.6";
   name = "librem-${version}";
-  src=fetchurl {
+  version = "0.4.6";
+
+  src = fetchurl {
     url = "http://www.creytiv.com/pub/rem-${version}.tar.gz";
     sha256 = "0rgqy9pqn730ijxvz1gk0virsf6jwjmq02s99jqqrfm3p0g6zs3w";
   };
-  buildInputs = [zlib openssl libre];
+
   makeFlags = [
-    "LIBRE_MK=${libre}/share/re/re.mk"
+    "PREFIX=$(out)"
     "LIBRE_INC=${libre}/include/re"
-    ''PREFIX=$(out)''
-  ]
-  ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
-  ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}"
-  ;
-  meta = {
-    homepage = "http://www.creytiv.com/rem.html";
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = with stdenv.lib.maintainers; [raskin];
-    license = with stdenv.lib.licenses; bsd3;
-    inherit version;
-    downloadPage = "http://www.creytiv.com/pub/";
-    updateWalker = true;
-    downloadURLRegexp = "/rem-.*[.]tar[.].*";
+    "LIBRE_MK=${libre}/share/re/re.mk"
+  ] ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
+    ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}";
+
+  buildInputs = [ libre openssl zlib ];
+
+  postInstall = ''
+    # Remove static object
+    rm -f $out/lib/librem.a
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Portable generic library for real-time audio and video processing";
+    homepage = http://www.creytiv.com/rem.html;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
   };
 }
