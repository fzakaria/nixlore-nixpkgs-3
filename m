From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Added bap
Date: Thu, 11 Jun 2015 17:33:18 +0000
Message-ID: <8292.patch.ef22b1b820c1@nixpkgs.nixlore.dev>
In-Reply-To: <8292@nixpkgs.nixlore.dev>
References: <8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8292/commits/ef22b1b820c175b1839f98061c27e6cb0c147b7f
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/bap/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bap/default.nix

diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
new file mode 100644
index 000000000000..f332baee9f3d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bap/default.nix
@@ -0,0 +1,33 @@
+{buildOcaml, fetchurl, camlp4, ocaml_oasis, bitstring, camlzip, cmdliner, cohttp, core_kernel, ezjsonm, faillib, fileutils, ocaml_lwt, ocamlgraph, ocurl, re, uri, zarith, piqi, piqi-ocaml, uuidm, clang, llvm_34, ulex, easy-format, xmlm, utop, which}:
+ 
+buildOcaml rec {
+  name = "bap";
+  version = "0.9.8";
+  src = fetchurl {
+    url = "https://github.com/BinaryAnalysisPlatform/bap/archive/v${version}.tar.gz";    
+    sha256 = "18lxl7svnqw5qcy7v07kw08207zc1z4ycqbs01hqhj9dyd9j9zh5";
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
+                  ];
+
+  installPhase = ''
+  cat <<EOF > baptop
+  #!/bin/bash
+  export OCAMLPATH=`echo $OCAMLPATH`:`echo $OCAMLFIND_DESTDIR`
+  exec `which utop` -require bap.top "\$@"
+  EOF
+  make install
+  '';
+
+  configureFlags = "--with-llvm-config llvm-config";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9996c21e988c..23f168705495 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4147,6 +4147,8 @@ let
 
     atdgen = callPackage ../development/ocaml-modules/atdgen { };
 
+    bap = callPackage ../development/ocaml-modules/bap { };
+
     base64 = callPackage ../development/ocaml-modules/base64 { };
 
     bolt = callPackage ../development/ocaml-modules/bolt { };
