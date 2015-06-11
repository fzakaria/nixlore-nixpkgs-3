From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Patch optcomp to work with camlp4 split in 4.02
Date: Thu, 11 Jun 2015 17:33:12 +0000
Message-ID: <8292.patch.4a2a2c16a56b@nixpkgs.nixlore.dev>
In-Reply-To: <8292@nixpkgs.nixlore.dev>
References: <8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8292/commits/4a2a2c16a56b625d25c02dc38ddf5551e4d01665
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also http://caml.inria.fr/mantis/view.php?id=6605
tl;dr ocamlbuild doesn't yet interact well with split camlp4
The included patch adds an extra tag which causes it to emit proper include directories.
---
 .../ocaml-modules/optcomp/camlp4.patch        | 73 +++++++++++++++++++
 .../ocaml-modules/optcomp/default.nix         |  1 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/optcomp/camlp4.patch

diff --git a/pkgs/development/ocaml-modules/optcomp/camlp4.patch b/pkgs/development/ocaml-modules/optcomp/camlp4.patch
new file mode 100644
index 000000000000..709f2a6d50a7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/optcomp/camlp4.patch
@@ -0,0 +1,73 @@
+diff -rupN optcomp-1.6.orig/myocamlbuild.ml optcomp-1.6.new/myocamlbuild.ml
+--- optcomp-1.6.orig/myocamlbuild.ml	2015-06-10 21:37:34.532000000 +0200
++++ optcomp-1.6.new/myocamlbuild.ml	2015-06-10 22:28:40.706000000 +0200
+@@ -324,8 +324,9 @@ module MyOCamlbuildFindlib = struct
+ 
+   (* This lists all supported packages. *)
+   let find_packages () =
+-    List.map before_space (split_nl & run_and_read "ocamlfind list")
++    List.map before_space (split_nl & run_and_read (exec_from_conf "ocamlfind" ^ " list"))
+ 
++  let camlp4_path = String.trim (run_and_read (exec_from_conf "ocamlfind" ^ " query camlp4"))
+ 
+   (* Mock to list available syntaxes. *)
+   let find_syntaxes () = ["camlp4o"; "camlp4r"]
+@@ -418,7 +419,13 @@ module MyOCamlbuildFindlib = struct
+           flag ["ocaml"; "package(threads)"; "doc"] (S[A "-I"; A "+threads"]);
+           flag ["ocaml"; "package(threads)"; "link"] (S[A "-thread"]);
+           flag ["ocaml"; "package(threads)"; "infer_interface"] (S[A "-thread"]);
+-
++          
++          (* Avoid hardcoded +camlp4 refs *)
++          flag ["ocaml"; "use_camlp4_custom"; "compile"] (S[A "-I"; A camlp4_path;
++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Parsers");
++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Filters");
++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Printers");
++                                                            ]); 
+       | _ ->
+           ()
+ end
+diff -rupN optcomp-1.6.orig/myocamlbuild.ml.rej optcomp-1.6.new/myocamlbuild.ml.rej
+--- optcomp-1.6.orig/myocamlbuild.ml.rej	1970-01-01 01:00:00.000000000 +0100
++++ optcomp-1.6.new/myocamlbuild.ml.rej	2015-06-10 22:29:47.739000000 +0200
+@@ -0,0 +1,28 @@
++--- myocamlbuild.ml	2015-06-10 21:37:34.532000000 +0200
+++++ myocamlbuild.ml	2015-06-10 22:15:56.422000000 +0200
++@@ -324,8 +327,9 @@ module MyOCamlbuildFindlib = struct
++ 
++   (* This lists all supported packages. *)
++   let find_packages () =
++-    List.map before_space (split_nl & run_and_read "ocamlfind list")
+++    List.map before_space (split_nl & run_and_read (exec_from_conf "ocamlfind" ^ " list"))
++ 
+++  let camlp4_path = String.trim (run_and_read (exec_from_conf "ocamlfind" ^ " query camlp4"))
++ 
++   (* Mock to list available syntaxes. *)
++   let find_syntaxes () = ["camlp4o"; "camlp4r"]
++@@ -418,7 +430,13 @@ module MyOCamlbuildFindlib = struct
++           flag ["ocaml"; "package(threads)"; "doc"] (S[A "-I"; A "+threads"]);
++           flag ["ocaml"; "package(threads)"; "link"] (S[A "-thread"]);
++           flag ["ocaml"; "package(threads)"; "infer_interface"] (S[A "-thread"]);
++-
+++          
+++          (* Avoid hardcoded +camlp4 refs *)
+++          flag ["ocaml"; "use_camlp4_custom"; "compile"] (S[A "-I"; A camlp4_path;
+++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Parsers");
+++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Filters");
+++                                                            A "-I"; A (camlp4_path ^ "/Camlp4Printers");
+++                                                            ]); 
++       | _ ->
++           ()
++ end
+diff -rupN optcomp-1.6.orig/_tags optcomp-1.6.new/_tags
+--- optcomp-1.6.orig/_tags	2015-06-10 21:37:34.531000000 +0200
++++ optcomp-1.6.new/_tags	2015-06-10 22:28:58.404000000 +0200
+@@ -1,7 +1,7 @@
+ # -*- conf -*-
+ 
+ <src/pa_optcomp.ml>: syntax_camlp4o
+-<src/optcomp_{o,r}.*>: use_camlp4_full
++<src/optcomp_{o,r}.*>: use_camlp4_full, use_camlp4_custom
+ 
+ # OASIS_START
+ # DO NOT EDIT (digest: 54f80de4770febb3be98588ec0abde0d)
diff --git a/pkgs/development/ocaml-modules/optcomp/default.nix b/pkgs/development/ocaml-modules/optcomp/default.nix
index b134a842c5c0..24a867e4dc5f 100644
--- a/pkgs/development/ocaml-modules/optcomp/default.nix
+++ b/pkgs/development/ocaml-modules/optcomp/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ocaml findlib camlp4];
 
+  patches = [ ./camlp4.patch ];
 
   meta =  {
     homepage = https://github.com/diml/optcomp;
