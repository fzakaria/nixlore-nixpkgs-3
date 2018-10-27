From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lzo: Split into multiple outputs
Date: Sat, 27 Oct 2018 17:18:50 +0000
Message-ID: <49294.patch.bba83762dfa6@nixpkgs.nixlore.dev>
In-Reply-To: <49294@nixpkgs.nixlore.dev>
References: <49294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49294/commits/bba83762dfa69074706bea6f4012961ff1ecb7af
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libarchive/default.nix | 2 +-
 pkgs/development/libraries/lzo/default.nix        | 4 +++-
 pkgs/tools/networking/vtun/default.nix            | 2 +-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 7625abf38fb3..3434380ac4a1 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     sed -i $lib/lib/libarchive.la \
       -e 's|-lcrypto|-L${openssl.out}/lib -lcrypto|' \
-      -e 's|-llzo2|-L${lzo}/lib -llzo2|'
+      -e 's|-llzo2|-L${lzo.out}/lib -llzo2|'
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/lzo/default.nix b/pkgs/development/libraries/lzo/default.nix
index c7667b554f4e..abd9ca24f479 100644
--- a/pkgs/development/libraries/lzo/default.nix
+++ b/pkgs/development/libraries/lzo/default.nix
@@ -8,11 +8,13 @@ stdenv.mkDerivation rec {
     sha256 = "0wm04519pd3g8hqpjqhfr72q8qmbiwqaxcs3cndny9h86aa95y60";
   };
 
+  outputs = [ "out" "dev" "doc" ];
+
   configureFlags = [ "--enable-shared" ];
 
   enableParallelBuilding = true;
 
-  doCheck = true; # not cross;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     description = "Real-time data (de)compression library";
diff --git a/pkgs/tools/networking/vtun/default.nix b/pkgs/tools/networking/vtun/default.nix
index d2cbb5d8a4ee..c5d6c7b81351 100644
--- a/pkgs/tools/networking/vtun/default.nix
+++ b/pkgs/tools/networking/vtun/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ lzo openssl zlib yacc flex ];
 
   configureFlags = [
-    "--with-lzo-headers=${lzo}/include/lzo"
+    "--with-lzo-headers=${lzo.dev}/include/lzo"
     "--with-ssl-headers=${openssl.dev}/include/openssl"
     "--with-blowfish-headers=${openssl.dev}/include/openssl"
   ];
