From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] alt-ergo: 2.6.5 -> 2.7.0pre3
Date: Thu, 17 Dec 2026 11:06:08 +0000
Message-ID: <603639.patch.c2006c167eab@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/c2006c167eab4216137b6cf62f766ab4f0c116d8
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-ergo/package.nix | 44 ++++++++++++++++------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/al/alt-ergo/package.nix b/pkgs/by-name/al/alt-ergo/package.nix
index 32ff5adeaca5..401fa621750d 100644
--- a/pkgs/by-name/al/alt-ergo/package.nix
+++ b/pkgs/by-name/al/alt-ergo/package.nix
@@ -1,33 +1,44 @@
 {
   darwin,
-  fetchurl,
   lib,
   ocamlPackages,
   stdenv,
+  fetchFromGitHub,
 }:
 
 let
   pname = "alt-ergo";
-  version = "2.6.5";
+  version = "2.7.0pre3";
 
-  src = fetchurl {
-    url = "https://github.com/OCamlPro/alt-ergo/releases/download/v${version}/alt-ergo-${version}.tbz";
-    hash = "sha256-iAmjBUOsalJlifcZjZ9IWDaRkJae/OszDmnkPEr1Lps=";
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "alt-ergo";
+    rev = "b397333e74443d2779fb3ba28c54407f73e128be";
+    hash = "sha256-pdTi1fLfach+U/768j2d3wMs9GbDYWyMIvEBgkTsU0k=";
   };
+
+  postPatch = ''
+    substituteInPlace dune-project \
+      --replace-fail "(version dev)" "(version ${version})"
+  '';
 in
 
+# TODO: alt-ergo-smt-float-plugin
+
 let
   alt-ergo-lib = ocamlPackages.buildDunePackage {
     pname = "alt-ergo-lib";
-    inherit version src;
+    inherit version src postPatch;
     buildInputs = with ocamlPackages; [ ppx_blob ];
+    nativeBuildInputs = with ocamlPackages; [
+      crunch
+    ];
     propagatedBuildInputs = with ocamlPackages; [
       camlzip
       dolmen_loop
       dune-build-info
       fmt
       ocplib-simplex
-      ppx_deriving
       seq
       stdlib-shims
       zarith
@@ -35,30 +46,25 @@ let
   };
 in
 
-let
-  alt-ergo-parsers = ocamlPackages.buildDunePackage {
-    pname = "alt-ergo-parsers";
-    inherit version src;
-    nativeBuildInputs = [ ocamlPackages.menhir ];
-    propagatedBuildInputs = [ alt-ergo-lib ] ++ (with ocamlPackages; [ psmt2-frontend ]);
-  };
-in
-
 ocamlPackages.buildDunePackage {
 
-  inherit pname version src;
+  inherit
+    pname
+    version
+    src
+    postPatch
+    ;
 
   nativeBuildInputs = [
     ocamlPackages.menhir
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
   propagatedBuildInputs = [
-    alt-ergo-parsers
+    alt-ergo-lib
   ]
   ++ (with ocamlPackages; [
     cmdliner
     dune-site
-    ppxlib
   ]);
 
   outputs = [
