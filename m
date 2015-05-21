From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh: fix libsodium linking resolves pkg-config errors for anything linking against libssh
Date: Thu, 21 May 2015 23:15:43 +0000
Message-ID: <7934.patch.3e06aa3aa926@nixpkgs.nixlore.dev>
In-Reply-To: <7934@nixpkgs.nixlore.dev>
References: <7934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7934/commits/3e06aa3aa9261fc1325811d7f813df12b89cfc6a
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libssh/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libssh/default.nix b/pkgs/development/libraries/libssh/default.nix
index 533cdc1a7093..e5d01f213cbc 100644
--- a/pkgs/development/libraries/libssh/default.nix
+++ b/pkgs/development/libraries/libssh/default.nix
@@ -35,8 +35,10 @@ stdenv.mkDerivation rec {
     sha256 = "0as07vz3h5qa14ysvgsddb90m1qh605p6ccv6kf1sr1k3wsbql85";
   };
 
-  nativeBuildInputs = [ pkgconfig cmake ];
-  buildInputs = [ optHeimdal optZlib optLibsodium crypto ];
+  postPatch = ''
+    # Fix headers to use libsodium instead of NaCl
+    sed -i 's,nacl/,sodium/,g' ./include/libssh/curve25519.h src/curve25519.c
+  '';
 
   cmakeFlags = [
     "-DWITH_GSSAPI=${if optHeimdal != null then "ON" else "OFF"}"
@@ -56,13 +58,12 @@ stdenv.mkDerivation rec {
     "-DWITH_EXAMPLES=OFF"
     "-DWITH_NACL=${if optLibsodium != null then "ON" else "OFF"}"
   ] ++ stdenv.lib.optionals (optLibsodium != null) [
-    "-DNACL_LIBRARY=${optLibsodium}/lib"
+    "-DNACL_LIBRARY=${optLibsodium}/lib/libsodium.so"
     "-DNACL_INCLUDE_DIR=${optLibsodium}/include"
   ];
 
-  postPatch = ''
-    sed -i 's,nacl/,sodium/,g' include/libssh/curve25519.h src/curve25519.c
-  '';
+  nativeBuildInputs = [ pkgconfig cmake ];
+  buildInputs = [ optHeimdal optZlib optLibsodium crypto ];
 
   meta = with stdenv.lib; {
     description = "SSH client library";
