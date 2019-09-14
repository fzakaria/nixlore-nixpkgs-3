From: "Thibaut Robert" <thibaut.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apply suggestion from code review
Date: Sat, 14 Sep 2019 10:55:44 +0000
Message-ID: <68780.patch.8229967cdca2@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780/commits/8229967cdca2e27ecef1d714bdff42ab47abb73f
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix               | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index 90c7714af27f..b4f3cb46f150 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11, stoken, zlib, fetchgit, darwin } :
+{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11 ? null, stoken, zlib, fetchgit, PCSC } :
 
 assert (openssl != null) == (gnutls == null);
 assert (openssl != null) -> (libp11 != null);
@@ -29,7 +29,7 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ openssl gnutls gmp libxml2 p11-kit stoken zlib ]
-    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC
+    ++ lib.optional stdenv.isDarwin PCSC
     ++ lib.optional (openssl != null) libp11;
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33057a56ede0..37a803f3672b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9093,11 +9093,14 @@ in
   openconnect = openconnect_gnutls;
 
   openconnect_openssl = callPackage ../tools/networking/openconnect {
+    inherit (darwin.apple_sdk.frameworks) PCSC;
     gnutls = null;
   };
 
   openconnect_gnutls = callPackage ../tools/networking/openconnect {
+    inherit (darwin.apple_sdk.frameworks) PCSC;
     openssl = null;
+    libp11 = null;
   };
 
   ding-libs = callPackage ../tools/misc/ding-libs { };
