From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] ocamlPackages.camlp4: enable structuredAttrs, use finalAttrs
Date: Sat, 19 Dec 2026 22:52:23 +0000
Message-ID: <604836.patch.6b0792902d6d@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/6b0792902d6d6379067ebe3637058007279cc6c4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225223.pgrLKIE25vgyGuI3Ba_gnGu-peW73GI14HMrRFEi1Vg@z>

---
 .../tools/ocaml/camlp4/default.nix            | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
index ae434dbddeb7..22db3dfee22a 100644
--- a/pkgs/development/tools/ocaml/camlp4/default.nix
+++ b/pkgs/development/tools/ocaml/camlp4/default.nix
@@ -98,12 +98,12 @@ let
   );
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "camlp4";
   inherit (param) version;
 
   src = fetchzip {
-    url = "https://github.com/ocaml/camlp4/archive/${version}.tar.gz";
+    url = "https://github.com/ocaml/camlp4/archive/${finalAttrs.version}.tar.gz";
     inherit (param) sha256;
   };
 
@@ -127,23 +127,22 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = false;
 
   dontAddPrefix = true;
+  configureFlags = [
+    "--bindir=${placeholder "out"}/bin"
+    "--libdir=${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib"
+    "--pkgdir=${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib"
+  ];
 
   preConfigure = ''
     # increase stack space for spacetime variant of the compiler
     # https://github.com/ocaml/ocaml/issues/7435
     # but disallowed by darwin sandbox
     ulimit -s unlimited || true
-
-    configureFlagsArray=(
-      --bindir=$out/bin
-      --libdir=$out/lib/ocaml/${ocaml.version}/site-lib
-      --pkgdir=$out/lib/ocaml/${ocaml.version}/site-lib
-    )
   '';
 
   postConfigure = ''
     substituteInPlace camlp4/META.in \
-    --replace +camlp4 $out/lib/ocaml/${ocaml.version}/site-lib/camlp4
+    --replace-fail +camlp4 $out/lib/ocaml/${ocaml.version}/site-lib/camlp4
   '';
 
   makeFlags = [ "all" ];
@@ -155,6 +154,8 @@ stdenv.mkDerivation rec {
 
   dontStrip = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Software system for writing extensible parsers for programming languages";
     homepage = "https://github.com/ocaml/camlp4";
@@ -162,4 +163,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.WITH lib.licenses.lgpl2Only lib.licenses.ocamlLgplLinkingException;
     broken = !(params ? ${ocaml.meta.branch});
   };
-}
+})
