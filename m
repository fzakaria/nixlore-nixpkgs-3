From: "kiloreux" <kiloreux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Implement required changes
Date: Tue, 08 Aug 2017 07:09:18 +0000
Message-ID: <28034.patch.6f7f06375c5d@nixpkgs.nixlore.dev>
In-Reply-To: <28034@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034/commits/6f7f06375c5dd115f57d63e12d8d8c9957abe5fa
X-GitHub-Login: kiloreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopencore/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libopencore/default.nix b/pkgs/development/libraries/libopencore/default.nix
index 6eacfdb63713..6dbd190e7c96 100644
--- a/pkgs/development/libraries/libopencore/default.nix
+++ b/pkgs/development/libraries/libopencore/default.nix
@@ -1,11 +1,15 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl };
 
+let
+    version = "0.1.5";
+in 
 stdenv.mkDerivation {
-  name = "opencore-amr";
+  name = "opencore-amr-${version}";
   src = fetchurl {
-    url = https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-0.1.5.tar.gz;
+    url = "https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-${version}.tar.gz";
     sha256 = "0hfk9khz3by0119h3jdwgdfd7jgkdbzxnmh1wssvylgnsnwnq01c";
   };
+  
   meta = {
     homepage = https://opencore-amr.sourceforge.io/;
     description = "Library of OpenCORE Framework implementation of Adaptive Multi Rate Narrowband and Wideband (AMR-NB and AMR-WB) speech codec. 
