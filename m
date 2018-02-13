From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ocaml Janestreet Packages: fix installation path of stub dlls.
Date: Tue, 13 Feb 2018 13:34:53 +0000
Message-ID: <34931.patch.6b7fd7060c77@nixpkgs.nixlore.dev>
In-Reply-To: <34931@nixpkgs.nixlore.dev>
References: <34931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34931/commits/6b7fd7060c776aa951f0c0b578db6648bc9f664a
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/default.nix      |  4 ++++
 .../ocaml-modules/janestreet/janePackage.nix  | 22 ++++++++++++++++---
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
index 27a65c502753..b6663993f339 100644
--- a/pkgs/development/ocaml-modules/janestreet/default.nix
+++ b/pkgs/development/ocaml-modules/janestreet/default.nix
@@ -238,6 +238,10 @@ rec {
     name = "ppx_expect";
     hash = "1bik53k51wcqv088f0h10n3ms9h51yvg6ha3g1s903i2bxr3xs6b";
     propagatedBuildInputs = [ ppx_inline_test ppx_fields_conv ppx_custom_printf ppx_assert ppx_variants_conv re ];
+    moveStubs = ''
+      mv "$out/lib/ocaml/${ocaml.version}/site-lib/stubslibs/dllexpect_test_collector_stubs.so" "$out/lib/ocaml/${ocaml.version}/site-lib/ppx_expect/collector/dllexpect_test_collector_stubs.so"
+    '';
+
     meta.description = "Cram like framework for OCaml";
   };
 
diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
index 6d6a4d714422..e53d322d6eac 100644
--- a/pkgs/development/ocaml-modules/janestreet/janePackage.nix
+++ b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchFromGitHub, ocaml, jbuilder, findlib }:
+{ stdenv, fetchFromGitHub, ocaml, jbuilder, findlib, opam }:
 
-{ name, version ? "0.9.0", buildInputs ? [], hash, meta, ...}@args:
+{ name, version ? "0.9.0", buildInputs ? [], hash, meta, moveStubs ? null,
+  ...}@args:
 
 if !stdenv.lib.versionAtLeast ocaml.version "4.03"
 then throw "${name}-${version} is not available for OCaml ${ocaml.version}" else
@@ -18,7 +19,22 @@ stdenv.mkDerivation (args // {
 
   buildInputs = [ ocaml jbuilder findlib ] ++ buildInputs;
 
-  inherit (jbuilder) installPhase;
+  installPhase =
+    let defaultMoveStubs = ''
+    stubslibs="$out/lib/ocaml/${ocaml.version}/site-lib/stubslibs"
+    if [ -d $stubslibs ]
+    then
+      for dll in $stubslibs/dll*.so
+      do
+        mv $dll $OCAMLFIND_DESTDIR/${name}
+      done
+    fi
+    '';
+    in
+    ''
+    ${opam}/bin/opam-installer -i --prefix=$out --libdir=$OCAMLFIND_DESTDIR
+    '' +
+    args.moveStubs or defaultMoveStubs;
 
   meta = {
     license = stdenv.lib.licenses.asl20;
