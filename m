From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] highlight: Add support for darwin, suspecting needs gcc
Date: Sun, 19 Mar 2017 19:08:54 +0000
Message-ID: <24070.patch.44e654bb0645@nixpkgs.nixlore.dev>
In-Reply-To: <24070@nixpkgs.nixlore.dev>
References: <24070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24070/commits/44e654bb06455fe5639c8e27ff461394437d9348
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

highlight: Fixed isDarwin [gcc]
---
 pkgs/tools/text/highlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 3d8bfbf03f82..e368a65af480 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, getopt, lua, boost, pkgconfig }:
+{ stdenv, fetchurl, getopt, lua, boost, pkgconfig, gcc }:
 
 stdenv.mkDerivation rec {
   name = "highlight-${version}";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "8a14b49f5e0c07daa9f40b4ce674baa00bb20061079473a5d386656f6d236d05";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig ] ++ stdenv.lib.optional stdenv.isDarwin  gcc ;
 
   buildInputs = [ getopt lua boost ];
 
