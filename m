From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlformat: add from 0.11.0 to 0.14.2
Date: Sun, 24 May 2020 18:19:25 +0000
Message-ID: <88799.patch.8beadb859a9d@nixpkgs.nixlore.dev>
In-Reply-To: <88799@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799/commits/8beadb859a9dd9fc51a998d4ea0370d660c0c115
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declare several versions of OCamlformat.

OCamlformat is still a bit unstable and it's common to work on several
projects that each use a different version.

Define every versions at once and share code
---
 .../tools/ocaml/ocamlformat/default.nix       | 103 +++++++++++++++---
 pkgs/top-level/all-packages.nix               |   5 +-
 2 files changed, 92 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index 069f0471595d..860f46c5c4d3 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -1,19 +1,48 @@
 { lib, fetchurl, ocamlPackages }:
 
-with ocamlPackages; buildDunePackage rec {
-  pname = "ocamlformat";
-  version = "0.15.0";
+with ocamlPackages;
 
-  minimumOCamlVersion = "4.06";
+let
+  mkOCamlformat = {
+      version,
+      sha256,
+      buildInputs,
+      useDune2 ? true,
+      tarballName ? "ocamlformat-${version}.tbz",
+      # The 'url' argument can be removed when 0.11.0 is pruned
+      url ? "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/${tarballName}"
+    }:
+    buildDunePackage rec {
+      pname = "ocamlformat";
 
-  useDune2 = true;
+      minimumOCamlVersion = "4.06";
 
-  src = fetchurl {
-    url = "https://github.com/ocaml-ppx/ocamlformat/releases/download/${version}/ocamlformat-${version}.tbz";
-    sha256 = "0190vz59n6ma9ca1m3syl3mc8i1smj1m3d8x1jp21f710y4llfr6";
-  };
+      src = fetchurl {
+        inherit url sha256;
+      };
+
+      inherit version useDune2 buildInputs;
+
+      meta = {
+        inherit (src.meta) homepage;
+        description = "Auto-formatter for OCaml code";
+        maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
+        license = lib.licenses.mit;
+      };
+    };
+
+  post_0_11_buildInputs = [
+    cmdliner
+    fpath
+    ocaml-migrate-parsetree
+    odoc
+    re
+    stdio
+    uuseg
+    uutf
+  ];
 
-  buildInputs = [
+  post_0_14_buildInputs = [
     cmdliner
     fpath
     ocaml-migrate-parsetree
@@ -25,11 +54,55 @@ with ocamlPackages; buildDunePackage rec {
     fix
     menhir
   ];
+in
 
-  meta = {
-    homepage = "https://github.com/ocaml-ppx/ocamlformat";
-    description = "Auto-formatter for OCaml code";
-    maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
-    license = lib.licenses.mit;
+rec {
+  ocamlformat_0_11_0 = mkOCamlformat {
+    version = "0.11.0";
+    url = "https://github.com/ocaml-ppx/ocamlformat/archive/0.11.0.tar.gz";
+    sha256 = "0bl3c7b40wz5slnzcbbjimrnphhgk03vvm8bbb60ybp1k1jyr5lw";
+    useDune2 = false;
+    buildInputs = post_0_11_buildInputs;
   };
+
+  ocamlformat_0_12 = mkOCamlformat {
+    version = "0.12";
+    sha256 = "1zi8x597dhp2822j6j28s84yyiqppl7kykpwqqclx6ybypvlzdpj";
+    useDune2 = false;
+    buildInputs = post_0_11_buildInputs;
+  };
+
+  ocamlformat_0_13_0 = mkOCamlformat rec {
+    version = "0.13.0";
+    sha256 = "0ki2flqi3xkhw9mfridivb6laxm7gml8rj9qz42vqmy9yx76jjxq";
+    tarballName = "ocamlformat-${version}-2.tbz";
+    useDune2 = false;
+    buildInputs = post_0_11_buildInputs;
+  };
+
+  ocamlformat_0_14_0 = mkOCamlformat {
+    version = "0.14.0";
+    sha256 = "070c0x6z5y0lyls56zm34g8lyc093wkr0jfp50dvrkr9fk1sx2wi";
+    buildInputs = post_0_14_buildInputs;
+  };
+
+  ocamlformat_0_14_1 = mkOCamlformat {
+    version = "0.14.1";
+    sha256 = "03wn46xib63748157xchj7gflkw5000fcjw6n89h9g82q9slazaa";
+    buildInputs = post_0_14_buildInputs;
+  };
+
+  ocamlformat_0_14_2 = mkOCamlformat {
+    version = "0.14.2";
+    sha256 = "16phz1sg9b070p6fm8d42j0piizg05vghdjmw8aj7xm82b1pm7sz";
+    buildInputs = post_0_14_buildInputs;
+  };
+
+  ocamlformat_0_15_0 = mkOCamlformat {
+    version = "0.15.0";
+    sha256 = "0190vz59n6ma9ca1m3syl3mc8i1smj1m3d8x1jp21f710y4llfr6";
+    buildInputs = post_0_14_buildInputs;
+  };
+
+  ocamlformat = ocamlformat_0_15_0;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9046b940c4b..480af3e6d201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9513,7 +9513,10 @@ in
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
-  ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
+  inherit (callPackage ../development/tools/ocaml/ocamlformat { })
+    ocamlformat # lastest version
+    ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
+    ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_15_0;
 
   orc = callPackage ../development/compilers/orc { };
 
