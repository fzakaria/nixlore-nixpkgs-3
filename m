From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg-turbo: don't change ABI, don't add *.a
Date: Sun, 11 Nov 2018 22:08:17 +0000
Message-ID: <50249.patch.dd69374a63a9@nixpkgs.nixlore.dev>
In-Reply-To: <50249@nixpkgs.nixlore.dev>
References: <50249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50249/commits/dd69374a63a9ea57b1fbe1d464bb3757e00bc139
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(refers to the parent commit)
---
 pkgs/development/libraries/libjpeg-turbo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
index 826fd81a38a6..4e654168d4b4 100644
--- a/pkgs/development/libraries/libjpeg-turbo/default.nix
+++ b/pkgs/development/libraries/libjpeg-turbo/default.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     cmakeFlagsArray+=(
       "-DCMAKE_INSTALL_BINDIR=$bin/bin"
-      "-DWITH_JPEG8=1"
-      "-DWITH_JPEG9=1"
+      "-DENABLE_STATIC=0"
     )
   '';
 
