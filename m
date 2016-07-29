From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero: 0.8.8.4 -> 0.9.4
Date: Fri, 29 Jul 2016 23:19:41 +0000
Message-ID: <17371.patch.24e17f999723@nixpkgs.nixlore.dev>
In-Reply-To: <17371@nixpkgs.nixlore.dev>
References: <17371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17371/commits/24e17f999723b83af3c4e90e282f138d6ad26311
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/monero/default.nix | 29 ++++++++++++++---------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/monero/default.nix b/pkgs/applications/misc/monero/default.nix
index 1fa5d1a28d57..7f4311c2f490 100644
--- a/pkgs/applications/misc/monero/default.nix
+++ b/pkgs/applications/misc/monero/default.nix
@@ -1,17 +1,21 @@
-{ stdenv, fetchurl, cmake, boost }:
+{ stdenv, fetchFromGitHub, cmake, boost, miniupnpc, pkgconfig, unbound }:
 
 let
-  version = "0.8.8.4";
+  version = "0.9.4";
 in
 stdenv.mkDerivation {
   name = "monero-${version}";
 
-  src = fetchurl {
-    url = "https://github.com/monero-project/bitmonero/archive/v${version}.tar.gz";
-    sha256 = "0bbhqjjzh922aymjqrnl2hd3r8x6p7x5aa5jidv3l4d77drhlgzy";
+  src = fetchFromGitHub {
+    owner = "monero-project";
+    repo = "bitmonero";
+    rev = "v${version}";
+    sha256 = "1qzpy1mxz0ky6hfk1gf67ybbr9xy6p6irh6zwri35h1gb97sbc3c";
   };
 
-  buildInputs = [ cmake boost ];
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ boost miniupnpc unbound ];
 
   # these tests take a long time and don't
   # always complete in the build environment
@@ -20,14 +24,17 @@ stdenv.mkDerivation {
   NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
 
   doCheck = false;
-  checkTarget = "test-release"; # this would be the target
 
   installPhase = ''
     install -Dt "$out/bin/" \
-        src/bitmonerod \
-        src/connectivity_tool \
-        src/simpleminer \
-        src/simplewallet
+        bin/bitmonerod \
+        bin/blockchain_converter \
+        bin/blockchain_dump \
+        bin/blockchain_export \
+        bin/blockchain_import \
+        bin/cn_deserialize \
+        bin/simpleminer \
+        bin/simplewallet
   '';
 
   meta = with stdenv.lib; {
