From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Pass JDK to expression instead of JRE
Date: Tue, 14 Oct 2014 21:59:33 +0000
Message-ID: <4528.patch.510cfedba5cb@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/510cfedba5cb0920962914a18bf7ea5f7f140bbd
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-cloud-sdk/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/virtualization/google-cloud-sdk/default.nix b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
index 7f3adf62f712..bf0b1161efb4 100644
--- a/pkgs/tools/virtualization/google-cloud-sdk/default.nix
+++ b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, jre, which }:
+{ stdenv, fetchurl, python, jdk, which }:
 
 stdenv.mkDerivation {
 
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
     sha256 = "cc649eb16195c73c2668a73931e46635dd02fc24090cf137a20806b11911c705";
   };
 
-  buildInputs = [ python jre which ];
+  buildInputs = [ python jdk which ];
 
   preConfigure =
     ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d97b889850d..c16e66b650d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1206,7 +1206,7 @@ let
 
   google-cloud-sdk = callPackage ../tools/virtualization/google-cloud-sdk {
     python = python27;
-    jre = jdk;
+    jdk = jdk;
   };
 
   gdmap = callPackage ../tools/system/gdmap { };
