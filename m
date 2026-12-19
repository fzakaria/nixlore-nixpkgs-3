From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] ocamlPackages.camlidl: enable strictDeps, structuredAttrs, modernize
Date: Sat, 19 Dec 2026 22:52:32 +0000
Message-ID: <604836.patch.1a64fb0bf1eb@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/1a64fb0bf1eb0e1153eda7a83e0bb86202bd8507
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225232.egSeDhW4HXcsQ_Q1nAKak7HpQGZKmixvNdk1cy1zmqc@z>

---
 .../tools/ocaml/camlidl/default.nix           | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlidl/default.nix b/pkgs/development/tools/ocaml/camlidl/default.nix
index 4897a9b597cd..f2af8f3b3011 100644
--- a/pkgs/development/tools/ocaml/camlidl/default.nix
+++ b/pkgs/development/tools/ocaml/camlidl/default.nix
@@ -6,28 +6,30 @@
   writeText,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-camlidl";
   version = "1.12";
 
   src = fetchFromGitHub {
     owner = "xavierleroy";
     repo = "camlidl";
-    rev = "camlidl112";
+    tag = "camlidl112";
     hash = "sha256-ONPQMDFaU2OzFa5jgMVKx+ZRKk8ZgBZyk42vDvbM7E0=";
   };
 
   nativeBuildInputs = [ ocaml ];
 
+  strictDeps = true;
+
   # build fails otherwise
   enableParallelBuilding = false;
 
   preBuild = ''
     mv config/Makefile.unix config/Makefile
-    substituteInPlace config/Makefile --replace BINDIR=/usr/local/bin BINDIR=$out
-    substituteInPlace config/Makefile --replace 'OCAMLLIB=$(shell $(OCAMLC) -where)' OCAMLLIB=$out/lib/ocaml/${ocaml.version}/site-lib/camlidl
-    substituteInPlace config/Makefile --replace CPP=cpp CPP=${stdenv.cc}/bin/cpp
-    substituteInPlace lib/Makefile --replace '$(OCAMLLIB)/Makefile.config' "${ocaml}/lib/ocaml/Makefile.config"
+    substituteInPlace config/Makefile --replace-fail BINDIR=/usr/local/bin BINDIR=$out
+    substituteInPlace config/Makefile --replace-fail 'OCAMLLIB=$(shell $(OCAMLC) -where)' OCAMLLIB=$out/lib/ocaml/${ocaml.version}/site-lib/camlidl
+    substituteInPlace config/Makefile --replace-fail CPP=cpp CPP=${stdenv.cc}/bin/cpp
+    substituteInPlace lib/Makefile --replace-fail '$(OCAMLLIB)/Makefile.config' "${ocaml}/lib/ocaml/Makefile.config"
     mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/camlidl/caml
     mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/camlidl/stublibs
   '';
@@ -36,7 +38,7 @@ stdenv.mkDerivation rec {
     cat >$out/lib/ocaml/${ocaml.version}/site-lib/camlidl/META <<EOF
     # Courtesy of GODI
     description = "Stub generator"
-    version = "${version}"
+    version = "${finalAttrs.version}"
     archive(byte) = "com.cma"
     archive(native) = "com.cmxa"
     EOF
@@ -49,6 +51,8 @@ stdenv.mkDerivation rec {
     export NIX_LDFLAGS+=" -L $1/lib/ocaml/${ocaml.version}/site-lib/camlidl"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Stub code generator and COM binding for Objective Caml";
     mainProgram = "camlidl";
@@ -57,4 +61,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.roconnor ];
     broken = !(lib.versionAtLeast ocaml.version "4.03");
   };
-}
+})
