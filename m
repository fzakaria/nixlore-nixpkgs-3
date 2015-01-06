From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ghc-with-packages: add an optional exposeGhc parameter
Date: Tue, 06 Jan 2015 14:47:21 +0000
Message-ID: <5605.patch.ac73a0c5a26c@nixpkgs.nixlore.dev>
In-Reply-To: <5605@nixpkgs.nixlore.dev>
References: <5605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5605/commits/ac73a0c5a26c978c184310caf81ea5704be8e5ec
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/with-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/with-packages.nix b/pkgs/development/compilers/ghc/with-packages.nix
index 9909c49e1435..25823bad13e9 100644
--- a/pkgs/development/compilers/ghc/with-packages.nix
+++ b/pkgs/development/compilers/ghc/with-packages.nix
@@ -1,4 +1,6 @@
-{ stdenv, ghc, packages, buildEnv, makeWrapper, ignoreCollisions ? false }:
+{ stdenv, ghc, packages, buildEnv, makeWrapper
+, ignoreCollisions ? false, exposeGHC ? false
+}:
 
 # This wrapper works only with GHC 6.12 or later.
 assert stdenv.lib.versionOlder "6.12" ghc.version;
@@ -31,6 +33,7 @@ let
   docDir        = "$out/share/doc/ghc/html";
   packageCfgDir = "${libDir}/package.conf.d";
   isHaskellPkg  = x: (x ? pname) && (x ? version);
+  optionalString = stdenv.lib.optionalString;
 in
 if packages == [] then ghc else
 buildEnv {
@@ -44,6 +47,7 @@ buildEnv {
       rm -f $out/bin/$prg
       makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
         --add-flags '"-B$NIX_GHC_LIBDIR"'               \
+        ${optionalString exposeGHC "--add-flags '-package ghc'"} \
         --set "NIX_GHC"        "$out/bin/ghc"           \
         --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
         --set "NIX_GHC_DOCDIR" "${docDir}"              \
@@ -54,6 +58,7 @@ buildEnv {
       rm -f $out/bin/$prg
       makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
         --add-flags "-f $out/bin/ghc"                   \
+        ${optionalString exposeGHC "--add-flags '-package ghc'"} \
         --set "NIX_GHC"        "$out/bin/ghc"           \
         --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
         --set "NIX_GHC_DOCDIR" "${docDir}"              \
