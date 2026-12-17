From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ocamlPackages.mlcuddidl: fix build with OCaml 5.x
Date: Thu, 17 Dec 2026 11:06:02 +0000
Message-ID: <603639.patch.96f8e2cda123@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/96f8e2cda1236d6a3dc7cc877021ba5a18e43fbe
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mlcuddidl/default.nix       |   8 +-
 .../mlcuddidl/ocaml5-support.patch            | 135 ++++++++++++++++++
 2 files changed, 141 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/mlcuddidl/ocaml5-support.patch

diff --git a/pkgs/development/ocaml-modules/mlcuddidl/default.nix b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
index d503a106dcff..15a254a7b6e2 100644
--- a/pkgs/development/ocaml-modules/mlcuddidl/default.nix
+++ b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchFromGitHub,
   fetchFromGitLab,
   ocaml,
   findlib,
@@ -22,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2tyZ1O8XARsJwU/+R7nM18hIPMYPk5JgbqgIzM9Xzfg=";
   };
 
+  patches = lib.optionals (lib.versionAtLeast ocaml.version "5.0") [
+    ./ocaml5-support.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail '-ccopt "' '-ccopt="'
@@ -53,9 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://pop-art.inrialpes.fr/people/bjeannet/mlxxxidl-forge/mlcuddidl/index.html";
     license = with lib.licenses; [
       bsd3 # cudd
-      lgpl21Only # mlcuddidl
+      lgpl21Only # mlcuddidl (conflicting information, OPAM says LGPL 2.0 + linking exception)
     ];
     maintainers = with lib.maintainers; [ luc65r ];
-    broken = lib.versionAtLeast ocaml.version "5.0";
   };
 })
diff --git a/pkgs/development/ocaml-modules/mlcuddidl/ocaml5-support.patch b/pkgs/development/ocaml-modules/mlcuddidl/ocaml5-support.patch
new file mode 100644
index 000000000000..90f5cfbdd6e5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mlcuddidl/ocaml5-support.patch
@@ -0,0 +1,135 @@
+From d0a34eab8b032643f113f493a1c65e4eabb03dcd Mon Sep 17 00:00:00 2001
+From: Charles de Haro <deharo@di.ens.fr>
+Date: Wed, 25 Mar 2026 22:09:39 +0100
+Subject: [PATCH] Update for OCaml 5
+
+---
+ configure   |  9 ---------
+ cudd_caml.c | 16 ++++++++--------
+ cuddaux.h   |  2 +-
+ opam/opam   |  4 ++--
+ weakke.ml   |  6 ++++--
+ 5 files changed, 15 insertions(+), 22 deletions(-)
+
+diff --git a/configure b/configure
+index ab42604..c8c2987 100755
+--- a/configure
++++ b/configure
+@@ -111,15 +111,6 @@ find_xcmd AWK awk;
+ # OCaml
+ 
+ find_ocmd OCAMLC ocamlc;
+-
+-overs=$(${OCAMLC} -version);
+-case "${overs}" in
+-    [1-3].* | 4.0[1-3].* | [5-9]* | [1-9][0-9]*)
+-	err "OCaml version found is ${overs}: OCaml >= 4.04 & < 5 is required.";;
+-    *)
+-	:;;
+-esac
+-
+ find_ocmd OCAMLOPT ocamlopt;
+ find_ocmd OCAMLDEP ocamldep;
+ find_ocmd OCAMLDOC ocamldoc;
+diff --git a/cudd_caml.c b/cudd_caml.c
+index 662b91d..6bb5846 100644
+--- a/cudd_caml.c
++++ b/cudd_caml.c
+@@ -1080,7 +1080,7 @@ value camlidl_cudd_avdd_iter_cube(value _v_closure, value _v_no)
+ 	_v_val = type.value;
+       }
+       else {
+-	_v_val = copy_double(val);
++	_v_val = caml_copy_double(val);
+       }
+       caml_callback2(_v_closure,_v_array,_v_val);
+     }
+@@ -1604,8 +1604,8 @@ DdNode* camlidl_cudd_custom_op2(DdManager* dd, struct op2* op,
+ 	  _v_G = cuddauxCamlV(G);
+ 	}
+ 	else {
+-	  _v_F = copy_double(cuddV(F));
+-	  _v_G = copy_double(cuddV(G));
++	  _v_F = caml_copy_double(cuddV(F));
++	  _v_G = caml_copy_double(cuddV(G));
+ 	}
+ 	_v_val = caml_callback2_exn(op->closure2, _v_F, _v_G);
+ 	res = camlidl_cudd_custom_result(&op->common2,_v_val);
+@@ -1654,9 +1654,9 @@ DdNode* camlidl_cudd_custom_op3(DdManager* dd, struct op3* op, DdNode* F, DdNode
+ 	  _v_H = cuddauxCamlV(H);
+ 	}
+ 	else {
+-	  _v_F = copy_double(cuddV(F));
+-	  _v_G = copy_double(cuddV(G));
+-	  _v_H = copy_double(cuddV(H));
++	  _v_F = caml_copy_double(cuddV(F));
++	  _v_G = caml_copy_double(cuddV(G));
++	  _v_H = caml_copy_double(cuddV(H));
+ 	}
+ 	_v_val = caml_callback3_exn(op->closure3,_v_F,_v_G,_v_H);
+ 	res = camlidl_cudd_custom_result(&op->common3,_v_val);
+@@ -1707,8 +1707,8 @@ DdNode* camlidl_cudd_custom_test2(DdManager* dd, struct test2* op, DdNode* F, Dd
+ 	  _v_G = cuddauxCamlV(G);
+ 	}
+ 	else {
+-	  _v_F = copy_double(cuddV(F));
+-	  _v_G = copy_double(cuddV(G));
++	  _v_F = caml_copy_double(cuddV(F));
++	  _v_G = caml_copy_double(cuddV(G));
+ 	}
+ 	_v_val = caml_callback2_exn(op->closure2t, _v_F, _v_G);
+ 	res = camlidl_cudd_custom_resultbool(&op->common2t,_v_val);
+diff --git a/cuddaux.h b/cuddaux.h
+index 71f9898..4df5615 100644
+--- a/cuddaux.h
++++ b/cuddaux.h
+@@ -323,7 +323,7 @@ static inline DdNode* cuddauxUniqueType(struct CuddauxMan* man, CuddauxType* typ
+ }
+ static inline value Val_type(bool caml, CuddauxType* type)
+ {
+-  return caml ? type->value : copy_double(type->dbl);
++  return caml ? type->value : caml_copy_double(type->dbl);
+ }
+ static inline value Val_DdNode(bool caml, DdNode* node)
+ {
+diff --git a/opam/opam b/opam/opam
+index 207b81e..321eac9 100644
+--- a/opam/opam
++++ b/opam/opam
+@@ -7,14 +7,14 @@ dev-repo: "git+https://framagit.org/nberth/mlcuddidl.git"
+ license: "LGPL-2.0-only WITH OCaml-LGPL-linking-exception"
+ build: [
+   ["./configure"
+-     "--disable-profiling" { arch = "arm64" | ( os = "macos" & os-version >= "10.14" ) } ]
++     "--disable-profiling" { arch = "arm64" | ( os = "macos" ) } ]
+   [make "-j%{jobs}%"]
+ ]
+ install: [
+   [make "install"]
+ ]
+ depends: [
+-  "ocaml" {>= "4.04" & < "5"}
++  "ocaml" {>= "5"}
+   "ocamlfind"  {build}
+   "camlidl"
+   "ocamlbuild" {build}
+diff --git a/weakke.ml b/weakke.ml
+index e7286ff..e2a0d86 100644
+--- a/weakke.ml
++++ b/weakke.ml
+@@ -120,8 +120,10 @@ let test_shrink_bucket t =
+       t.table.(t.rover) <- emptybucket;
+       t.hashes.(t.rover) <- [| |];
+     end else begin
+-      Obj.truncate (Obj.repr bucket) (prev_len + 1);
+-      Obj.truncate (Obj.repr hbucket) prev_len;
++      let newbucket = Weak.create prev_len in
++      Weak.blit bucket 0 newbucket 0 prev_len;
++      t.table.(t.rover) <- newbucket;
++      t.hashes.(t.rover) <- Array.sub hbucket 0 prev_len
+     end;
+     if len > t.limit && prev_len <= t.limit then t.oversize <- t.oversize - 1;
+   end;
+-- 
+2.56.0
+
