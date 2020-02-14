From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] changed as suggested.
Date: Fri, 14 Feb 2020 22:45:15 +0000
Message-ID: <80143.patch.356c0625f4ee@nixpkgs.nixlore.dev>
In-Reply-To: <80143@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143/commits/356c0625f4ee7d681a02dfc293a8622da09afa3f
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogdf/default.nix | 22 ++++++++++-----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
index 8a136713475c..438a9f3ef5ca 100644
--- a/pkgs/development/libraries/ogdf/default.nix
+++ b/pkgs/development/libraries/ogdf/default.nix
@@ -1,27 +1,25 @@
 { stdenv, fetchFromGitHub, cmake, doxygen }:
 
 stdenv.mkDerivation rec {
-  name = "ogdf-${version}";
+  pname = "ogdf";
   version = "2020.02";
   src = fetchFromGitHub {
-    owner = "ogdf";
-    repo = "ogdf";
-    rev = "be4452b6c36575d11a04d5bb1b362edeb8173eaa";
+    owner = pname;
+    repo = pname;
+    rev = "catalpa-202002";
     sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
   };
 
   hardeningDisable = [ "all" ];
   nativeBuildInputs = [ cmake doxygen ];
-  cmakeFlags = [ "-DOGDF_WARNING_ERRORS=OFF"
-                 "-DCMAKE_CXX_FLAGS=-fPIC"
-               ];
+  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-fPIC" ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Open Graph Drawing Framework/Open Graph algorithms and Data structure Framework";
-    homepage = http://www.ogdf.net;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = with stdenv.lib.maintainers; [ ianwookim ];
-    platforms = stdenv.lib.platforms.all;
+    homepage = "http://www.ogdf.net";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.ianwookim ];
+    platforms = platforms.all;
     longDescription = ''
       OGDF stands both for Open Graph Drawing Framework (the original name) and
       Open Graph algorithms and Data structures Framework.
