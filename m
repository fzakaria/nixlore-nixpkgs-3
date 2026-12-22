From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/71] ocamlPackages.camlp4: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:05:13 +0000
Message-ID: <605990.patch.1fe6ef9c6dee@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/1fe6ef9c6dee112b96d88899336d715c77973d3e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140513.HTiLr7cf6wMVtPjPF9xWAQnQoTv6AxRt3V9nmrhUcP8@z>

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
