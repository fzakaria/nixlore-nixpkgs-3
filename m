From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nsis: don't disable stripping
Date: Wed, 06 Mar 2019 21:32:52 +0000
Message-ID: <56990.patch.f929120b1b62@nixpkgs.nixlore.dev>
In-Reply-To: <56990@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990/commits/f929120b1b6226d4baaa6e4836e1a429d9a74470
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index ef097c84d8a9..ea2fa073e07f 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -35,7 +35,6 @@ in stdenv.mkDerivation rec {
     "APPEND_CPPPATH=${ZLIB_HOME}/include"
     "APPEND_LIBPATH=${ZLIB_HOME}/lib"
     "NSIS_CONFIG_CONST_DATA=no"
-    "STRIP=no"
   ];
 
   preBuild = ''
@@ -45,8 +44,6 @@ in stdenv.mkDerivation rec {
   prefixKey = "PREFIX=";
   installTargets = "install-compiler";
 
-  dontStrip = true;
-
   meta = with stdenv.lib; {
     description = "NSIS is a free scriptable win32 installer/uninstaller system that doesn't suck and isn't huge";
     homepage = https://nsis.sourceforge.io/;
