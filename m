From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esy: init at 0.6.2 WIP
Date: Thu, 23 Apr 2020 01:09:51 +0000
Message-ID: <85835.patch.f97c70ba9cfc@nixpkgs.nixlore.dev>
In-Reply-To: <85835@nixpkgs.nixlore.dev>
References: <85835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85835/commits/f97c70ba9cfc3020a6fb4b36c7a17a06e810e9ec
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following on from PR #65098, this commit makes dose3 compile (all that
was missing was to compile the native version of cudf), and also esy.
Various packages have been updated too, and esy's node dependency
esy-solve-cudf has been packaged. A new overlay is added for
esyOcamlPackages, as mainline cmdliner doesn't successfully compile esy.
It's anticipated that more esy-specific deviations might occur.

Most of these changes were taken and adapted from
https://github.com/esy/esy/pull/994.
---
 .../ocaml-modules/cudf/default.nix            |  14 ++-
 .../ocaml-modules/dose3/default.nix           |  10 +-
 .../ocaml-modules/opam-core/default.nix       |   4 +-
 .../ocaml-modules/opam-state/default.nix      |   2 +-
 pkgs/development/tools/ocaml/esy/default.nix  | 103 ++++++++++++++++--
 .../tools/ocaml/esy/solve-cudf.nix            |  53 +++++++++
 pkgs/top-level/all-packages.nix               |   9 +-
 pkgs/top-level/ocaml-packages.nix             |  11 ++
 8 files changed, 185 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/tools/ocaml/esy/solve-cudf.nix

diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
index 0a7b9485c1d6..a6daf4f3a26e 100644
--- a/pkgs/development/ocaml-modules/cudf/default.nix
+++ b/pkgs/development/ocaml-modules/cudf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ocaml, ocamlbuild, findlib, ocaml_extlib, perl }:
+{ stdenv, fetchurl, ocaml, ocamlbuild, findlib, ocaml_extlib, perl, ncurses }:
 
 stdenv.mkDerivation rec {
   pname = "cudf";
@@ -9,21 +9,29 @@ stdenv.mkDerivation rec {
     sha256 = "0771lwljqwwn3cryl0plny5a5dyyrj4z6bw66ha5n8yfbpcy8clr";
   };
 
+  dontConfigure = true;
+
+  nativeBuildInputs = [ ncurses ];
+
   buildInputs = [
     ocaml
     ocamlbuild
     findlib
-    ocaml_extlib
     perl
   ];
 
+  propagatedBuildInputs = [ ocaml_extlib ];
+
   makeFlags = [
     "OCAMLLIBDIR=$(out)/lib"
     "BINDIR=$(out)/bin"
     "LIBDIR=$(out)/lib"
-    "INCDIR=$(out)/include"
   ];
 
+  buildPhase = ''
+    make all opt
+  '';
+
   createFindlibDestdir = true;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
index c5cd1df4709d..9a3bec2074bf 100644
--- a/pkgs/development/ocaml-modules/dose3/default.nix
+++ b/pkgs/development/ocaml-modules/dose3/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, ocaml, ocamlbuild, findlib
-, cppo, cudf, ocamlgraph, ocaml_extlib, re, perl }:
+, cppo, cudf, ocamlgraph, ocaml_extlib, re, perl, ncurses }:
 
 let base_patch_url = "https://raw.githubusercontent.com/ocaml/opam-repository/master/packages/dose3/dose3.5.0.1/files";
 in
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  nativeBuildInputs = [ ncurses ]; # for tput
+
   buildInputs = [
     ocaml
     ocamlbuild
@@ -47,9 +49,13 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "BINDIR=$(out)/bin"
     "LIBDIR=$(out)/lib"
-    "INCDIR=$(out)/include"
   ];
 
+  preInstall = ''
+    substituteInPlace Makefile.config \
+      --replace "-destdir \$(LIBDIR)" ""
+  '';
+
   createFindlibDestdir = true;
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/opam-core/default.nix b/pkgs/development/ocaml-modules/opam-core/default.nix
index 881d897f58e9..71f9408a5918 100644
--- a/pkgs/development/ocaml-modules/opam-core/default.nix
+++ b/pkgs/development/ocaml-modules/opam-core/default.nix
@@ -3,13 +3,13 @@
 
 buildDunePackage rec {
   pname = "opam-core";
-  version = "2.0.5";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "ocaml";
     repo = "opam";
     rev = version;
-    sha256 = "0pf2smq2sdcxryq5i87hz3dv05pb3zasb1is3kxq1pi1s4cn55mx";
+    sha256 = "1p719ccn9wnzk6impsnwr809yh507h8f37dx9nn64b1hsyb5z8ax";
   };
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/opam-state/default.nix b/pkgs/development/ocaml-modules/opam-state/default.nix
index 65ab95bcce92..100d153b60e2 100644
--- a/pkgs/development/ocaml-modules/opam-state/default.nix
+++ b/pkgs/development/ocaml-modules/opam-state/default.nix
@@ -4,7 +4,7 @@ buildDunePackage rec {
   pname = "opam-state";
   inherit (opam-repository) version src enable_checks;
 
-  buildInputs = [
+  propagatedBuildInputs = [
     opam-repository
   ];
 
diff --git a/pkgs/development/tools/ocaml/esy/default.nix b/pkgs/development/tools/ocaml/esy/default.nix
index 31153d52dbf6..032e27131dac 100644
--- a/pkgs/development/tools/ocaml/esy/default.nix
+++ b/pkgs/development/tools/ocaml/esy/default.nix
@@ -1,25 +1,62 @@
-{ stdenv, fetchFromGitHub, ocamlPackages, reason }:
-
-with ocamlPackages;
+{ stdenv, fetchFromGitHub, fetchurl, buildDunePackage, ocamlPackages, esy-solve-cudf, reason }:
 
 buildDunePackage rec {
   pname = "esy";
-  version = "0.5.8";
+  version = "0.6.2";
 
-  src = fetchFromGitHub {
-    owner = "esy";
-    repo = "esy";
-    rev = "v${version}";
-    sha256 = "0n2606ci86vqs7sm8icf6077h5k6638909rxyj43lh55ah33l382";
-  };
+  srcs = [
+    (fetchFromGitHub {
+      owner = "esy";
+      repo = "esy";
+      rev = "v${version}";
+      sha256 = "1k2mlykgldm17akk9f7g8na68w7kshffnkpnhbawpk6bczh6xjmx";
+    })
+    (fetchurl {
+      url = "https://registry.npmjs.org/esy/${version}";
+      sha256 = "0byqaby0x54cmrhgsk4p8p4nz2f6cqdxkk2zdz10aja89rp0pj0l";
+    })
+  ];
+
+  # causes https://github.com/kamilchm/nix-esy/issues/1
+  patches = [
+    (fetchurl {
+      url = "https://patch-diff.githubusercontent.com/raw/esy/esy/pull/988.patch";
+      sha256 = "1cx1f806g8mzhv183cxj7cl8cxfq967ls8pafgdilssg4aj26mj4";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace esy-build/Scope.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace esy-install/Fetch.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace bin/Project.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace bin/esy.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+  '';
+
+  outputs = [ "out" "npm" ];
 
-  buildInputs = [
+  unpackPhase = '' # basically the default unpackPhase, just only on first source
+    runHook preUnpack
+    set -- $srcs
+    unpackFile $1
+    sourceRoot="source"
+    chmod -R u+w -- $sourceRoot
+    runHook postUnpack
+  '';
+
+  useDune2 = true;
+
+  buildInputs = with ocamlPackages; [
     angstrom
     astring
     bos
     cmdliner
     cudf
     dose3
+    dune-configurator
     fmt
     logs
     lwt_ppx
@@ -40,10 +77,52 @@ buildDunePackage rec {
     yojson
   ];
 
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname},${pname}-build-package
+    runHook postBuild
+  '';
+
+  # |- bin
+  #   |- esy
+  # |- lib
+  #   |- default
+  #     |- bin
+  #       |- esy.exe
+  #       |- esyInstallRelease.js
+  #     |- esy-build-package
+  #       |- bin
+  #       |- esyBuildPackageCommand.exe
+  #       |- esyRewritePrefixCommand.exe
+  #   |- node_modules
+  #     |- esy-solve-cudf
+  #       |- package.json
+  #       |- esySolveCudfCommand.exe
+  # |- package.json
+
+  postInstall = ''
+    mkdir -p $out/lib/default/bin
+    mkdir -p $out/lib/default/esy-build-package/bin
+    mkdir -p $out/lib/node_modules/esy-solve-cudf
+    mv $out/bin/esy $out/lib/default/bin/esy.exe
+    mv $out/bin/esyInstallRelease.js $out/lib/default/bin/
+    mv $out/bin/esy-build-package $out/lib/default/esy-build-package/bin/esyBuildPackageCommand.exe
+    mv $out/bin/esy-rewrite-prefix $out/lib/default/esy-build-package/bin/esyRewritePrefixCommand.exe
+    ln -s $out/lib/default/bin/esy.exe $out/bin/esy
+    set -- $srcs
+    cp $2 $out/package.json
+
+    # install esy-solve-cudf dependency
+    cp ${esy-solve-cudf}/bin/esy-solve-cudf $out/lib/node_modules/esy-solve-cudf/esySolveCudfCommand.exe
+    cp ${esy-solve-cudf.npm}/package.json $out/lib/node_modules/esy-solve-cudf/package.json
+
+    mkdir $npm
+    cp $2 $npm/package.json
+  '';
+
   meta = {
     description = "package.json workflow for native development with Reason/OCaml";
     license = stdenv.lib.licenses.bsd2;
-    maintainers = [ stdenv.lib.maintainers.Zimmi48 ];
     homepage = "https://esy.sh";
   };
 }
diff --git a/pkgs/development/tools/ocaml/esy/solve-cudf.nix b/pkgs/development/tools/ocaml/esy/solve-cudf.nix
new file mode 100644
index 000000000000..5f48ec56be25
--- /dev/null
+++ b/pkgs/development/tools/ocaml/esy/solve-cudf.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, fetchFromGitHub, buildDunePackage, ocamlPackages }:
+
+buildDunePackage rec {
+  pname = "esy-solve-cudf";
+  version = "0.1.10";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "andreypopp";
+      repo = "esy-solve-cudf";
+      rev = "d293f2116def0b0b02eef487158ae440d21cc8db";
+      sha256 = "174q1wkr31dn8vsvnlj4hzfgvbamqq74n7wxhbccriqmv8lz5a3g";
+      fetchSubmodules = true;
+    })
+    (fetchurl {
+      url = "https://registry.npmjs.org/esy-solve-cudf/${version}";
+      sha256 = "19m793mydd8gcgw1mbn7pd8fw2rhnd00k5wpa4qkx8a3zn6crjjf";
+    })
+  ];
+
+  outputs = [ "out" "npm" ];
+
+  buildInputs = with ocamlPackages; [ ocaml findlib ];
+  propagatedBuildInputs = with ocamlPackages; [ cmdliner cudf ocaml_extlib ];
+
+  unpackPhase = '' # basically the default unpackPhase, just only on first source
+    runHook preUnpack
+    set -- $srcs
+    unpackFile $1
+    sourceRoot="source"
+    chmod -R u+w -- $sourceRoot
+    runHook postUnpack
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname},mccs
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir $npm
+    set -- $srcs
+    cp $2 $npm/package.json
+  '';
+
+  meta = {
+    homepage = https://github.com/andreypopp/esy-solve-cudf;
+    description = "package.json workflow for native development with Reason/OCaml";
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 458bdfdb83c8..7eaa84447b3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -255,7 +255,14 @@ in
 
   etBook = callPackage ../data/fonts/et-book { };
 
-  esy = callPackage ../development/tools/ocaml/esy { };
+  esy = callPackage ../development/tools/ocaml/esy {
+    ocamlPackages = ocaml-ng.esyOcamlPackages;
+    buildDunePackage = ocamlPackages.buildDunePackage;
+    esy-solve-cudf = callPackage ../development/tools/ocaml/esy/solve-cudf.nix {
+      inherit ocamlPackages;
+      inherit (ocamlPackages) buildDunePackage;
+    };
+  };
 
   fetchbower = callPackage ../build-support/fetchbower {
     inherit (nodePackages) bower2nix;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fb335aaa2f44..8bcb6378840f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1292,4 +1292,15 @@ in let inherit (pkgs) callPackage; in rec
   ocamlPackages_latest = ocamlPackages_4_10;
 
   ocamlPackages = ocamlPackages_4_09;
+
+  esyOcamlPackages = ocamlPackages.overrideScope' (self: super: {
+    cmdliner = super.cmdliner.overrideAttrs (oldAttrs : {
+      src = pkgs.fetchFromGitHub {
+        owner = "esy-ocaml";
+        repo = "cmdliner";
+        rev = "e9316bc34e4781ffdd51ffe6f2de7c59b36c741e";
+        sha256 = "0dly2gskcfh2cari5s87bfqahkf8jsxrzp2wb0madl3v9dgmil3b";
+      };
+    });
+  });
 }
