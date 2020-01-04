From: "piq9117" <piq9117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbvisualizer: 9.5.7 -> 10.0.25
Date: Sat, 04 Jan 2020 01:47:07 +0000
Message-ID: <76918.patch.61e8212b2ab1@nixpkgs.nixlore.dev>
In-Reply-To: <76918@nixpkgs.nixlore.dev>
References: <76918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76918/commits/61e8212b2ab18cfdbea3c5c9011034ac4d8a3db9
X-GitHub-Login: piq9117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbvisualizer/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/dbvisualizer/default.nix b/pkgs/applications/misc/dbvisualizer/default.nix
index fbeb965df380..d40cae93ff31 100644
--- a/pkgs/applications/misc/dbvisualizer/default.nix
+++ b/pkgs/applications/misc/dbvisualizer/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, jre, makeWrapper }:
 
-stdenv.mkDerivation {
-  name = "dbvisualizer-9.5.7";
+stdenv.mkDerivation rec {
+  pname = "dbvisualizer";
+  version = "10.0.25";
 
   src = fetchurl {
-    url = https://www.dbvis.com/product_download/dbvis-9.5.7/media/dbvis_unix_9_5_7.tar.gz;
-    sha256 = "1xv4fw7cji2ffvv7z8vjl5lap512pj60s2ynihirrqld7pmklnyr";
+    url = "https://www.dbvis.com/product_download/dbvis-${version}/media/dbvis_unix_${stdenv.lib.strings.replaceChars ["."] ["_"] version}.tar.gz";
+    sha256 = "0f9lqsvyxy0wa6hgdvc9vxvfb44xb46fgcdj5g9y013cj4nsqzf1";
   };
 
   buildInputs = [ makeWrapper ];
