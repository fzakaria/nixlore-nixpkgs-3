From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hdf5: Add szip as an optional dependency
Date: Sun, 22 Jun 2014 18:13:01 +0000
Message-ID: <3056.patch.d1f7bc7bcfd2@nixpkgs.nixlore.dev>
In-Reply-To: <3056@nixpkgs.nixlore.dev>
References: <3056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3056/commits/d1f7bc7bcfd2a0a48d22c98c5c626231291c5ea4
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds additional compression modes to hdf5.

Note: The szip license may not be compatible with everyone's use case. Hence,
it is an optional dependency.
---
 pkgs/tools/misc/hdf5/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 8b1f8a3b9644..1f5fb78d100c 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -2,6 +2,7 @@
 { stdenv
 , fetchurl
 , zlib ? null
+, szip ? null
 }:
 stdenv.mkDerivation {
   name = "hdf5-1.8.10-patch1";
@@ -11,7 +12,10 @@ stdenv.mkDerivation {
   };
 
   buildInputs = []
-    ++ stdenv.lib.optional (zlib != null) zlib;
+    ++ stdenv.lib.optional (zlib != null) zlib
+    ++ stdenv.lib.optional (szip != null) szip;
+
+  configureFlags = if szip != null then "--with-szlib=${szip}" else "";
   
   patches = [./bin-mv.patch];
   
