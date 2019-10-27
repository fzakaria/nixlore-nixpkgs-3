From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zstd: Build with CMake
Date: Sun, 27 Oct 2019 09:41:55 +0000
Message-ID: <72069.patch.60041df69ce1@nixpkgs.nixlore.dev>
In-Reply-To: <72069@nixpkgs.nixlore.dev>
References: <72069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72069/commits/60041df69ce1e2479ecd0acf548d2c9fca692143
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 49 ++++++++++++-------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 7c990fc8bf14..b96de3ce9988 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, fetchFromGitHub, fetchpatch, gnugrep
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, gnugrep
 , fixDarwinDylibNames
 , file
 , legacySupport ? false
-, static ? false, cmake }:
+, static ? false }:
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation rec {
   pname = "zstd";
   version = "1.4.3";
 
@@ -15,34 +15,42 @@ stdenv.mkDerivation (rec {
     owner = "facebook";
   };
 
+  outputs = [ "out" "lib" "dev" ];
+
   buildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
-  makeFlags = [
-    "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
+  nativeBuildInputs = [ cmake ];
+  patches = [(fetchpatch {
+    url = "https://github.com/facebook/zstd/commit/bda4669edc38c61e033bcf3905932e6d79c9d64a.diff";
+    sha256 = "0asnslwb5k6g8yfr263fddarfmawsmvpdvbfyww773na2mmvhk66";
+  })];
+  cmakeFlags = [
+    "-DZSTD_BUILD_SHARED:BOOL=${if static then "OFF" else "ON"}"
+    "-DZSTD_LEGACY_SUPPORT:BOOl=${if legacySupport then "ON" else "OFF"}"
+    "-DZSTD_BUILD_TESTS:BOOL=ON"
   ];
+  cmakeDir = "../build/cmake";
+  dontUseCmakeBuildDir = true;
+  preConfigure = ''
+    mkdir -p build_ && cd $_
+  '';
 
   checkInputs = [ file ];
   doCheck = true;
   preCheck = ''
-    substituteInPlace tests/playTests.sh \
+    substituteInPlace ../tests/playTests.sh \
       --replace 'MD5SUM="md5 -r"' 'MD5SUM="md5sum"'
   '';
 
-  installFlags = stdenv.lib.optionals (!static) [
-    "PREFIX=$(out)"
-  ];
-
   preInstall = stdenv.lib.optionalString (!static) ''
-    substituteInPlace programs/zstdgrep \
+    substituteInPlace ../programs/zstdgrep \
       --replace ":-grep" ":-${gnugrep}/bin/grep" \
       --replace ":-zstdcat" ":-$out/bin/zstdcat"
 
-    substituteInPlace programs/zstdless \
+    substituteInPlace ../programs/zstdless \
       --replace "zstdcat" "$out/bin/zstdcat"
   '';
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "Zstandard real-time compression algorithm";
     longDescription = ''
@@ -60,15 +68,4 @@ stdenv.mkDerivation (rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ orivej ];
   };
-} // stdenv.lib.optionalAttrs static {
-  nativeBuildInputs = [ cmake ];
-  patches = [(fetchpatch {
-    url = "https://github.com/facebook/zstd/commit/bda4669edc38c61e033bcf3905932e6d79c9d64a.diff";
-    sha256 = "0asnslwb5k6g8yfr263fddarfmawsmvpdvbfyww773na2mmvhk66";
-  })];
-  cmakeFlags = [
-    "-DZSTD_BUILD_SHARED:BOOL=OFF"
-    "-DZSTD_LEGACY_SUPPORT:BOOl=${if legacySupport then "ON" else "OFF"}"
-  ];
-  cmakeDir = "../build/cmake";
-})
+}
