From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/41] cygwin: zip
Date: Tue, 26 May 2015 10:35:27 +0000
Message-ID: <8003.patch.13e76131d80a@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/13e76131d80a8a38b8074ca7ef8c8868b75c7af7
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/zip/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index 92d8a22fa476..7f578eba39f6 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, enableNLS ? true, libnatspec ? null }:
+{ stdenv, fetchurl, enableNLS ? true, libnatspec ? null, libiconvOrNull }:
 
 assert enableNLS -> libnatspec != null;
 
@@ -13,13 +13,13 @@ stdenv.mkDerivation {
     sha256 = "0sb3h3067pzf3a7mlxn1hikpcjrsvycjcnj9hl9b1c3ykcgvps7h";
   };
 
-  buildFlags="-f unix/Makefile generic";
+  buildFlags="-f unix/Makefile ${if stdenv.isCygwin then "cygwin" else "generic"}";
 
   installFlags="-f unix/Makefile prefix=$(out) INSTALL=cp";
 
-  patches = if enableNLS then [ ./natspec-gentoo.patch.bz2 ] else [];
+  patches = stdenv.lib.optionals (enableNLS && !stdenv.isCygwin) [ ./natspec-gentoo.patch.bz2 ];
 
-  buildInputs = if enableNLS then [ libnatspec ] else [];
+  buildInputs = [ libiconvOrNull ] ++ stdenv.lib.optional enableNLS libnatspec;
 
   meta = {
     description = "Compressor/archiver for creating and modifying zipfiles";
