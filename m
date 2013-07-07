From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aescrypt: fix build on darwin
Date: Sun, 07 Jul 2013 09:16:38 +0000
Message-ID: <725.patch.3afa04b969f8@nixpkgs.nixlore.dev>
In-Reply-To: <725@nixpkgs.nixlore.dev>
References: <725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/725/commits/3afa04b969f8f6adb457d7debd724d373b81781f
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add libiconvOrEmpty to build inputs
* add '-liconv' to LDFLAGS
---
 pkgs/tools/misc/aescrypt/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/aescrypt/default.nix b/pkgs/tools/misc/aescrypt/default.nix
index 8e2427d61393..bec0840490d5 100644
--- a/pkgs/tools/misc/aescrypt/default.nix
+++ b/pkgs/tools/misc/aescrypt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, libiconvOrEmpty }:
  
 stdenv.mkDerivation rec {
   version = "3.0.9";
@@ -19,14 +19,16 @@ stdenv.mkDerivation rec {
     cp aescrypt_keygen $out/bin
   '';
  
-  buildInputs = [];
+  buildInputs = [ libiconvOrEmpty ];
+
+  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-liconv";
  
-  meta = {
+  meta = with stdenv.lib; {
     description = "A file encryption util that uses the industry standard Advanced Encryption Standard (AES) to easily and securely encrypt files";
-    homepage = http://www.aescrypt.com/;
-    license = "GPLv2";
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.qknight ];
+    homepage    = http://www.aescrypt.com/;
+    license     = licenses.gpl2;
+    maintainers = with maintainers; [ lovek323 qknight ];
+    platforms   = stdenv.lib.platforms.all;
   };
 }
 
