From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ocaml-bap: init at 8d1a7c
Date: Thu, 11 Jun 2015 17:39:57 +0000
Message-ID: <8293.patch.9b008376496a@nixpkgs.nixlore.dev>
In-Reply-To: <8293@nixpkgs.nixlore.dev>
References: <8293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8293/commits/9b008376496abb3ecd616876ef384f909c87f5ab
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/bap/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bap/default.nix

diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
new file mode 100644
index 000000000000..1c00e4d8952d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bap/default.nix
@@ -0,0 +1,42 @@
+{stdenv, buildOcaml, fetchgit, camlp4, ocaml_oasis, bitstring, camlzip, cmdliner, cohttp, core_kernel, ezjsonm, faillib, fileutils, ocaml_lwt, ocamlgraph, ocurl, re, uri, zarith, piqi, piqi-ocaml, uuidm, clang, llvm_34, ulex, easy-format, xmlm, utop, which, makeWrapper}:
+ 
+buildOcaml rec {
+  name = "bap";
+  version = "8d1a7c";
+  src = fetchgit {
+    url = "https://github.com/BinaryAnalysisPlatform/bap.git";    
+    rev = "8d1a7ca938320802c784adfa54ff5d851d5251d3";
+    sha256 = "04n50n22sbslijdcjlv0h1z5fwwxsj08bdw5n9lxrrfm6fakfpdv";
+  };
+
+  createFindlibDestdir = true;
+
+  buildInputs = [ camlp4 ocaml_oasis bitstring camlzip cmdliner cohttp
+                  core_kernel ezjsonm faillib fileutils ocaml_lwt
+                  ocamlgraph ocurl re uri zarith piqi piqi-ocaml uuidm
+                  clang llvm_34                  
+                  #rdeps
+                  utop
+                  #build tricks
+                  which
+                  makeWrapper
+                  ];
+
+  installPhase = ''
+  cat <<EOF > baptop
+  #!/bin/bash
+  export OCAMLPATH=`echo $OCAMLPATH`:`echo $OCAMLFIND_DESTDIR`
+  exec `which utop` -require bap.top "\$@"
+  EOF
+  make install
+  wrapProgram $out/bin/bapbuild --set OCAMLPATH `echo $OCAMLPATH`:`echo $OCAMLFIND_DESTDIR` --set PATH `echo $PATH`
+  '';
+
+  configureFlags = "--with-llvm-config llvm-config";
+
+  meta = with stdenv.lib; {
+    description = "Platform for binary analysis. It is written in OCaml, but can be used from other languages.";
+    homepage = https://github.com/BinaryAnalysisPlatform/bap/;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f9057a3e47b..da45bc41cf1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4211,6 +4211,8 @@ let
 
     base64 = callPackage ../development/ocaml-modules/base64 { };
 
+    bap = callPackage ../development/ocaml-modules/bap { };
+
     bolt = callPackage ../development/ocaml-modules/bolt { };
 
     bitstring_2_0_4 = callPackage ../development/ocaml-modules/bitstring/2.0.4.nix { };
