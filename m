From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lz4: fix build on darwin
Date: Sat, 11 May 2019 00:44:05 +0000
Message-ID: <61260.patch.639ba823f651@nixpkgs.nixlore.dev>
In-Reply-To: <61260@nixpkgs.nixlore.dev>
References: <61260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61260/commits/639ba823f651809e4c8b7d1476ff72c4b976706e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by fetching patch from upstream
---
 pkgs/tools/compression/lz4/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 3ca56e91a9ec..2685fdff8078 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, valgrind
+{ stdenv, fetchFromGitHub, fetchpatch, valgrind
 , enableStatic ? false, enableShared ? true
 }:
 
@@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
     owner = "lz4";
   };
 
+  patches = stdenv.lib.optional stdenv.isDarwin (fetchpatch {
+    name = "fix-darwin-detection.patch";
+    url = "https://github.com/lz4/lz4/commit/024216ef7394b6411eeaa5b52d0cec9953a44249.patch";
+    sha256 = "0j0j2pr6pkplxf083hlwl5q4cfp86q3wd8mc64bcfcr7ysc5pzl3";
+  });
+
   outputs = [ "out" "dev" ];
 
   buildInputs = stdenv.lib.optional doCheck valgrind;
