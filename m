From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libargon2: do not override pre/postInstall hook
Date: Sun, 09 Jul 2017 19:24:15 +0000
Message-ID: <27264.patch.b6d0c1eb18e2@nixpkgs.nixlore.dev>
In-Reply-To: <27264@nixpkgs.nixlore.dev>
References: <27264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27264/commits/b6d0c1eb18e2d7704989029b77ce3e6074a72b35
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libargon2/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
index 68df0a288fc8..79cbf09317cf 100644
--- a/pkgs/development/libraries/libargon2/default.nix
+++ b/pkgs/development/libraries/libargon2/default.nix
@@ -3,6 +3,7 @@
 stdenv.mkDerivation rec {
   name = "libargon2-${version}";
   version = "20161029";
+
   src = fetchFromGitHub {
     owner = "P-H-C";
     repo = "phc-winner-argon2";
@@ -11,14 +12,16 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out
-    make install PREFIX=$out
+    runHook preInstall
     mkdir -p $out/lib/pkgconfig
     substitute libargon2.pc $out/lib/pkgconfig/libargon2.pc \
       --replace @UPSTREAM_VER@ "${version}"                 \
       --replace @HOST_MULTIARCH@ ""                         \
       --replace 'prefix=/usr' "prefix=$out"
+
+    make install PREFIX=$out
     ln -s $out/lib/libargon2.so $out/lib/libargon2.so.0
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
