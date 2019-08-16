From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autogen: nuke $out references in $lib
Date: Fri, 16 Aug 2019 18:59:51 +0000
Message-ID: <66729.patch.2c2332e0b84d@nixpkgs.nixlore.dev>
In-Reply-To: <66729@nixpkgs.nixlore.dev>
References: <66729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66729/commits/2c2332e0b84d267f2aa6e32f9df2caa6273a3ee0
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shrinks the output size of autogen-lib from 92M to 33M.
---
 pkgs/development/tools/misc/autogen/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index ff5ce659d2e1..afa3342a7084 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, buildPackages, fetchurl, which, pkgconfig, perl, guile, libxml2 }:
+{ stdenv, buildPackages, fetchurl, which, pkgconfig, perl, guile, libxml2
+, removeReferencesTo }:
 
 stdenv.mkDerivation rec {
   name = "autogen-${version}";
@@ -11,7 +12,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "lib" "out" "man" "info" ];
 
-  nativeBuildInputs = [ which pkgconfig perl ]
+  nativeBuildInputs = [ which pkgconfig perl removeReferencesTo ]
     # autogen needs a build autogen when cross-compiling
     ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       buildPackages.buildPackages.autogen buildPackages.texinfo ];
@@ -43,7 +44,10 @@ stdenv.mkDerivation rec {
       sed -e "s|$dev/include|/no-such-autogen-include-path|" -i $f
       sed -e "s|$bin/bin|/no-such-autogen-bin-path|" -i $f
       sed -e "s|$lib/lib|/no-such-autogen-lib-path|" -i $f
+      sed -e "s|$out|/no-such-autogen-lib-path|" -i $f
     done
+
+    remove-references-to -t $out $lib/lib/lib*
   '';
 
   #doCheck = true; # 2 tests fail because of missing /dev/tty
