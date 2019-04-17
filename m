From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dedup: don't make openmp optional, per reviewer feedback
Date: Wed, 17 Apr 2019 01:15:58 +0000
Message-ID: <59752.patch.ea5f38eea11e@nixpkgs.nixlore.dev>
In-Reply-To: <59752@nixpkgs.nixlore.dev>
References: <59752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59752/commits/ea5f38eea11eadb4614944226b7cffbfbbb24c0f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/dedup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/dedup/default.nix b/pkgs/tools/backup/dedup/default.nix
index 91270e26085c..fdeacf91dd04 100644
--- a/pkgs/tools/backup/dedup/default.nix
+++ b/pkgs/tools/backup/dedup/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lz4, snappy, openmp ? null }:
+{ stdenv, fetchurl, lz4, snappy, openmp }:
 
 stdenv.mkDerivation rec {
   pname = "dedup";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     "CC:=$(CC)"
     "PREFIX=${placeholder "out"}"
     "MANPREFIX=${placeholder "out"}/share/man"
-  ] ++ stdenv.lib.optional (openmp != null) [
+    # These are likely wrong on some platforms, please report!
     "OPENMPCFLAGS=-fopenmp"
     "OPENMPLDLIBS=-lgomp"
   ];
