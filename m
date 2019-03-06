From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nsis: use zlib outputs directly
Date: Wed, 06 Mar 2019 21:32:53 +0000
Message-ID: <56990.patch.ec4bdc860ebf@nixpkgs.nixlore.dev>
In-Reply-To: <56990@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990/commits/ec4bdc860ebf020983d8eb5e8be8a05ed0a7c52b
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index ea2fa073e07f..f839223f729d 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -1,9 +1,6 @@
-{ stdenv, symlinkJoin, fetchurl, fetchzip, scons, zlib }:
+{ stdenv, fetchurl, fetchzip, scons, zlib }:
 
-let
-  ZLIB_HOME = symlinkJoin { name="zlib-wrap"; paths = [ zlib zlib.dev ]; };
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "nsis-${version}";
   version = "3.04";
 
@@ -32,8 +29,8 @@ in stdenv.mkDerivation rec {
     "SKIPPLUGINS=all"
     "SKIPUTILS=all"
     "SKIPMISC=all"
-    "APPEND_CPPPATH=${ZLIB_HOME}/include"
-    "APPEND_LIBPATH=${ZLIB_HOME}/lib"
+    "APPEND_CPPPATH=${zlib.dev}/include"
+    "APPEND_LIBPATH=${zlib}/lib"
     "NSIS_CONFIG_CONST_DATA=no"
   ];
 
