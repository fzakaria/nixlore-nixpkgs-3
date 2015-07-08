From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] strongswan: add TNC build option
Date: Wed, 08 Jul 2015 16:16:01 +0000
Message-ID: <8708.patch.6f727a8a8375@nixpkgs.nixlore.dev>
In-Reply-To: <8708@nixpkgs.nixlore.dev>
References: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708/commits/6f727a8a8375c234aa8feef8bb30009374c68aaf
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/strongswan/default.nix | 20 +++++++++++++++++---
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
index 7d427ac9622d..7a9edef50044 100644
--- a/pkgs/tools/networking/strongswan/default.nix
+++ b/pkgs/tools/networking/strongswan/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, gmp, pkgconfig, python, autoreconfHook }:
+{ stdenv, fetchurl, gmp, pkgconfig, python, autoreconfHook
+, curl, trousers, sqlite
+, enableTNC ? false }:
 
 stdenv.mkDerivation rec {
   name = "strongswan-5.3.2";
@@ -10,7 +12,9 @@ stdenv.mkDerivation rec {
 
   dontPatchELF = true;
 
-  buildInputs = [ gmp pkgconfig python autoreconfHook ];
+  buildInputs =
+    [ gmp pkgconfig python autoreconfHook ]
+    ++ stdenv.lib.optionals enableTNC [ curl trousers sqlite ];
 
   patches = [
     ./ext_auth-path.patch
@@ -18,7 +22,17 @@ stdenv.mkDerivation rec {
     ./updown-path.patch
   ];
 
-  configureFlags = [ "--enable-swanctl" "--enable-cmd" ];
+  configureFlags =
+    [ "--enable-swanctl" "--enable-cmd" ]
+    ++ stdenv.lib.optionals enableTNC [
+         "--disable-gmp" "--disable-aes" "--disable-md5" "--disable-sha1" "--disable-sha2" "--disable-fips-prf"
+         "--enable-curl" "--enable-openssl" "--enable-eap-identity" "--enable-eap-md5" "--enable-eap-mschapv2"
+         "--enable-eap-tnc" "--enable-eap-ttls" "--enable-eap-dynamic" "--enable-tnccs-20"
+         "--enable-tnc-imc" "--enable-imc-os" "--enable-imc-attestation"
+         "--enable-tnc-imv" "--enable-imv-attestation"
+         "--with-tss=trousers"
+         "--enable-aikgen"
+         "--enable-sqlite" ];
 
   NIX_LDFLAGS = "-lgcc_s" ;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c0a818b38fd..de30cfb392c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3066,6 +3066,8 @@ let
 
   strongswan = callPackage ../tools/networking/strongswan { };
 
+  strongswanTNC = callPackage ../tools/networking/strongswan { enableTNC=true; };
+
   su = shadow.su;
 
   subsonic = callPackage ../servers/misc/subsonic { };
