From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dirb: nitpicks
Date: Tue, 14 Nov 2017 10:06:59 +0000
Message-ID: <31652.patch.d0ad86531811@nixpkgs.nixlore.dev>
In-Reply-To: <31652@nixpkgs.nixlore.dev>
References: <31652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31652/commits/d0ad865318110dc7e5641dcda9c881dde4c8264f
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dirb/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/dirb/default.nix b/pkgs/tools/networking/dirb/default.nix
index 29539f013ead..d4837d28c825 100644
--- a/pkgs/tools/networking/dirb/default.nix
+++ b/pkgs/tools/networking/dirb/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, automake, autoconf, curl, autoreconfHook }:
+{ fetchurl, stdenv, autoreconfHook, curl }:
 
 let
   major = "2";
@@ -6,18 +6,22 @@ let
 in stdenv.mkDerivation rec {
   name = "dirb-${version}";
   version = "${major}.${minor}";
+
   src = fetchurl {
     url = "mirror://sourceforge/dirb/${version}/dirb${major}${minor}.tar.gz";
     sha256 = "0b7wc2gvgnyp54rxf1n9arn6ymrvdb633v6b3ah138hw4gg8lx7k";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ curl ];
+
   unpackPhase = ''
     tar -xf $src
     find . -exec chmod +x "{}" ";"
     export sourceRoot="dirb222"
   '';
 
-  prePatch = ''
+  postPatch = ''
     sed -i "s#/usr#$out#" src/dirb.c
   '';
 
@@ -26,9 +30,6 @@ in stdenv.mkDerivation rec {
     cp -r wordlists/ $out/share/dirb/
   '';
 
-  buildInputs = [ automake autoconf curl ];
-  preConfigure = "chmod +x configure";
-
   meta = {
     description = "A web content scanner";
     homepage = http://dirb.sourceforge.net/;
