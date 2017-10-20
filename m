From: "Guillaume Bouchard" <guillaum.bouchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] szip: 2.1 -> 2.1.1
Date: Fri, 20 Oct 2017 15:41:24 +0000
Message-ID: <30611.patch.43b1fb05c1a6@nixpkgs.nixlore.dev>
In-Reply-To: <30611@nixpkgs.nixlore.dev>
References: <30611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30611/commits/43b1fb05c1a6fd9012455caded31c8ca274c6808
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump because version 2.1 is now unavailable on the official
source, replaced by version 2.1.1.
---
 pkgs/development/libraries/szip/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/szip/default.nix b/pkgs/development/libraries/szip/default.nix
index 2ad2ed55d7c0..b74c58a2e38c 100644
--- a/pkgs/development/libraries/szip/default.nix
+++ b/pkgs/development/libraries/szip/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl }:
     
-stdenv.mkDerivation {
-  name = "szip-2.1";
+stdenv.mkDerivation rec {
+  name = "szip-${version}";
+  version = "2.1.1";
   src = fetchurl {
-    url = ftp://ftp.hdfgroup.org/lib-external/szip/2.1/src/szip-2.1.tar.gz;
-    sha256 = "1vym7r4by02m0yqj10023xyps5b21ryymnxb4nb2gs32arfxj5m8";
+    url = "ftp://ftp.hdfgroup.org/lib-external/szip/${version}/src/szip-${version}.tar.gz";
+    sha256 = "1a8415a7xifagb22aq9dmy7b2s5l0y6diany3b4qigylw6adlzc9";
   };
 
   meta = {
