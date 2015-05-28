From: "lethalman" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] Merge pull request #9589 from ragnard/rkt-fix-image-download
Date: Thu, 28 May 2015 18:01:21 +0000
Message-ID: <8043.patch.5935245f6780@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/5935245f6780523b2cd690a66b3623b2a68914bf
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rkt: Don't download stage1 image during build (fixes hydra build).
(cherry picked from commit 81e47bce00567cdc438748e99d001ad05118a466)
---
 pkgs/applications/virtualization/rkt/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/rkt/default.nix b/pkgs/applications/virtualization/rkt/default.nix
index 71aa7a710f9e..e873608733ac 100644
--- a/pkgs/applications/virtualization/rkt/default.nix
+++ b/pkgs/applications/virtualization/rkt/default.nix
@@ -1,7 +1,10 @@
 { stdenv, lib, autoconf, automake, go, file, git, wget, gnupg1, squashfsTools, cpio
-, fetchFromGitHub }:
+, fetchurl, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+let
+  coreosImageRelease = "738.1.0";
+  
+in stdenv.mkDerivation rec {
   version = "0.8.0";
   name = "rkt-${version}";
 
@@ -12,12 +15,19 @@ stdenv.mkDerivation rec {
       sha256 = "1abv9psd5w0m8p2kvrwyjnrclzajmrpbwfwmkgpnkydhmsimhnn0";
   };
 
+  stage1image = fetchurl {
+    url = "http://alpha.release.core-os.net/amd64-usr/${coreosImageRelease}/coreos_production_pxe_image.cpio.gz";
+    sha256 = "1rnb9rwms5g7f142d9yh169a5k2hxiximpgk4y4kqmc1294lqnl0";
+  };
+  
   buildInputs = [ autoconf automake go file git wget gnupg1 squashfsTools cpio ];
   
   preConfigure = ''
     ./autogen.sh
   '';
 
+  configureFlags = "--with-stage1-image-path=${stage1image}";
+  
   installPhase = ''
     mkdir -p $out/bin
     cp -Rv build-rkt-${version}/bin/* $out/bin
