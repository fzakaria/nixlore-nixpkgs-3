From: "Ossi Herrala" <oherrala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfr: Update to version 0_101 and remove platform restrictions
Date: Wed, 20 May 2015 06:11:00 +0000
Message-ID: <7910.patch.d2f21ab3fcf3@nixpkgs.nixlore.dev>
In-Reply-To: <7910@nixpkgs.nixlore.dev>
References: <7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7910/commits/d2f21ab3fcf33582afc7ede5452ab3c28d80e58e
X-GitHub-Login: oherrala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cfr is written in Java, so it should work in every platform supported
by jre. This fix makes cfr usable in Darwin.
---
 pkgs/development/tools/java/cfr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/java/cfr/default.nix b/pkgs/development/tools/java/cfr/default.nix
index 6025a59f44cb..a7be59a1fea1 100644
--- a/pkgs/development/tools/java/cfr/default.nix
+++ b/pkgs/development/tools/java/cfr/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, jre }:
 
-let version = "0_100"; in
+let version = "0_101"; in
 stdenv.mkDerivation rec {
   name = "cfr-${version}";
 
   src = fetchurl {
-    sha256 = "0q5kh5qdksykz339p55jz0q5cjqvxdzv3a7r4kkijgbfjm1ldr5f";
+    sha256 = "0zwl3whypdm2qrw3hwaqjnifkb4wcdn8fx9scrjkli54bhr6dqch";
     url = "http://www.benf.org/other/cfr/cfr_${version}.jar";
   };
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://www.benf.org/other/cfr/;
     license = with licenses; mit;
-    platforms = with platforms; linux;
+    platforms = with platforms; all;
     maintainers = with maintainers; [ nckx ];
   };
 
