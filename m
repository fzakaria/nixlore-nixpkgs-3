From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zstd: add static option
Date: Sun, 27 Oct 2019 09:41:54 +0000
Message-ID: <72069.patch.4833b69b609b@nixpkgs.nixlore.dev>
In-Reply-To: <72069@nixpkgs.nixlore.dev>
References: <72069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72069/commits/4833b69b609bbe01b8ef5447de34fc76906a1817
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake is used for static builds because the Makefile does not
offer a way to disable the shared library.
---
 pkgs/tools/compression/zstd/default.nix | 24 ++++++++++++++++++------
 pkgs/top-level/static.nix               |  4 ++++
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 5a153393ccdb..7c990fc8bf14 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -1,9 +1,10 @@
-{ stdenv, fetchFromGitHub, gnugrep
+{ stdenv, fetchFromGitHub, fetchpatch, gnugrep
 , fixDarwinDylibNames
 , file
-, legacySupport ? false }:
+, legacySupport ? false
+, static ? false, cmake }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   pname = "zstd";
   version = "1.4.3";
 
@@ -27,11 +28,11 @@ stdenv.mkDerivation rec {
       --replace 'MD5SUM="md5 -r"' 'MD5SUM="md5sum"'
   '';
 
-  installFlags = [
+  installFlags = stdenv.lib.optionals (!static) [
     "PREFIX=$(out)"
   ];
 
-  preInstall = ''
+  preInstall = stdenv.lib.optionalString (!static) ''
     substituteInPlace programs/zstdgrep \
       --replace ":-grep" ":-${gnugrep}/bin/grep" \
       --replace ":-zstdcat" ":-$out/bin/zstdcat"
@@ -59,4 +60,15 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ orivej ];
   };
-}
+} // stdenv.lib.optionalAttrs static {
+  nativeBuildInputs = [ cmake ];
+  patches = [(fetchpatch {
+    url = "https://github.com/facebook/zstd/commit/bda4669edc38c61e033bcf3905932e6d79c9d64a.diff";
+    sha256 = "0asnslwb5k6g8yfr263fddarfmawsmvpdvbfyww773na2mmvhk66";
+  })];
+  cmakeFlags = [
+    "-DZSTD_BUILD_SHARED:BOOL=OFF"
+    "-DZSTD_LEGACY_SUPPORT:BOOl=${if legacySupport then "ON" else "OFF"}"
+  ];
+  cmakeDir = "../build/cmake";
+})
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index d17080960329..8ccb1c87f814 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -181,6 +181,10 @@ in {
     staticOnly = true;
   };
 
+  zstd = super.zstd.override {
+    static = true;
+  };
+
   llvmPackages_8 = super.llvmPackages_8 // {
     libraries = super.llvmPackages_8.libraries // rec {
       libcxxabi = super.llvmPackages_8.libraries.libcxxabi.override {
