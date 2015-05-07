From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libre: remove static library
Date: Thu, 07 May 2015 15:48:01 +0000
Message-ID: <7749.patch.d524b48d6415@nixpkgs.nixlore.dev>
In-Reply-To: <7749@nixpkgs.nixlore.dev>
References: <7749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7749/commits/d524b48d6415eb808d79e0cc86ab04eb61bfe7ac
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libre/default.nix | 44 +++++++++++---------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/libre/default.nix b/pkgs/development/libraries/libre/default.nix
index 56e7084292cd..840d7a639d49 100644
--- a/pkgs/development/libraries/libre/default.nix
+++ b/pkgs/development/libraries/libre/default.nix
@@ -1,27 +1,33 @@
-{stdenv, fetchurl, zlib, openssl}:
+{ stdenv, fetchurl, openssl, zlib }:
+
 stdenv.mkDerivation rec {
-  version = "0.4.12";
   name = "libre-${version}";
-  src=fetchurl {
+  version = "0.4.12";
+
+  src = fetchurl {
     url = "http://www.creytiv.com/pub/re-${version}.tar.gz";
     sha256 = "1wjdcf5wr50d86rysj5haz53v7d58j7sszpc6k5b4mn1x6604i0d";
   };
-  buildInputs = [zlib openssl];
+
   makeFlags = [
-    "USE_ZLIB=1" "USE_OPENSSL=1" 
-    ''PREFIX=$(out)''
-  ]
-  ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
-  ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}"
-  ;
-  meta = {
-    homepage = "http://www.creytiv.com/re.html";
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = with stdenv.lib.maintainers; [raskin];
-    license = with stdenv.lib.licenses; bsd3;
-    inherit version;
-    downloadPage = "http://www.creytiv.com/pub/";
-    updateWalker = true;
-    downloadURLRegexp = "/re-.*[.]tar[.].*";
+    "PREFIX=$(out)"
+    "USE_OPENSSL=1"
+    "USE_ZLIB=1"
+  ] ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
+    ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}";
+
+  buildInputs = [ openssl zlib ];
+
+  postInstall = ''
+    # Remove static object
+    rm -f $out/lib/libre.a
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Portable generic library for real-time communications";
+    homepage = http://www.creytiv.com/re.html;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
   };
 }
