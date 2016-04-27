From: "Kridsada Thanabulpong" <sirn@ogsite.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aria2: enable building for darwin
Date: Wed, 27 Apr 2016 15:36:10 +0000
Message-ID: <15029.patch.4ef4964cb312@nixpkgs.nixlore.dev>
In-Reply-To: <15029@nixpkgs.nixlore.dev>
References: <15029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15029/commits/4ef4964cb312140ac0dcfe99dad00f5720282338
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/aria2/default.nix | 11 +++++------
 pkgs/top-level/all-packages.nix         |  4 +---
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/aria2/default.nix b/pkgs/tools/networking/aria2/default.nix
index 01c6500b1439..09db067991e8 100644
--- a/pkgs/tools/networking/aria2/default.nix
+++ b/pkgs/tools/networking/aria2/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, autoreconfHook
+{ stdenv, fetchurl, pkgconfig, autoreconfHook, cacert
 , openssl, c-ares, libxml2, sqlite, zlib, libssh2
-, Security
 }:
 
 stdenv.mkDerivation rec {
@@ -13,10 +12,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ openssl c-ares libxml2 sqlite zlib libssh2 ] ++
-    stdenv.lib.optional stdenv.isDarwin Security;
+  buildInputs = [ openssl c-ares libxml2 sqlite zlib libssh2 ];
 
-  configureFlags = [ "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt" ];
+  configureFlags = [ "--with-ca-bundle=${cacert}/etc/ssl/certs/ca-bundle.crt" ] ++
+    stdenv.lib.optional stdenv.isDarwin [ "--with-openssl" "--without-appletls" ];
 
   enableParallelBuilding = true;
 
@@ -25,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "A lightweight, multi-protocol, multi-source, command-line download utility";
     maintainers = with maintainers; [ koral jgeerds ];
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a10973312f33..e7ece261cea2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -504,9 +504,7 @@ in
 
   arc-gtk-theme = callPackage ../misc/themes/arc { };
 
-  aria2 = callPackage ../tools/networking/aria2 {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  aria2 = callPackage ../tools/networking/aria2 { };
   aria = self.aria2;
 
   at = callPackage ../tools/system/at { };
