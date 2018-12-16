From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] add opam dependencies for infer (using opam-lock)
Date: Sun, 16 Dec 2018 21:23:58 +0000
Message-ID: <52408.patch.152429762ed7@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/152429762ed70e99898fc7d4e0a6db4d7e6f3be2
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/infer-deps/default.nix     | 60 ++++++++++++++
 .../tools/analysis/infer-deps/opam.lock       | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/infer-deps/default.nix
 create mode 100644 pkgs/development/tools/analysis/infer-deps/opam.lock

diff --git a/pkgs/development/tools/analysis/infer-deps/default.nix b/pkgs/development/tools/analysis/infer-deps/default.nix
new file mode 100644
index 000000000000..c8ce70e6d007
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer-deps/default.nix
@@ -0,0 +1,60 @@
+{ stdenv,
+autoconf, automake, git, gnum4, ocaml, opam_1_2, perl, pkgconfig, python2, sqlite, which, zlib, }:
+
+stdenv.mkDerivation rec {
+  name = "infer-deps";
+  version = "0.15.0"; # version-locked to infer
+
+  src = ./.; # this is a trivial package - just opam deps for infer!
+
+  opamlock = ./opam.lock;
+
+  dontBuild = true;
+
+  # only need git for installing and using opam-lock
+  depsBuildBuild = [ git ];
+
+  buildInputs = [
+    autoconf
+	automake
+	gnum4
+    ocaml
+    opam_1_2
+    perl
+    pkgconfig
+    sqlite
+    which
+    zlib
+  ];
+
+  installPhase = "
+    # make sure we can git clone stuff (opam pin add -k git)
+    export GIT_SSL_NO_VERIFY=true
+
+    export OPAMROOT=$out/opam
+    export OCAML_VERSION='4.06.1+flambda'
+    export INFER_OPAM_SWITCH=infer-$OCAML_VERSION
+
+    mkdir -p $OPAMROOT
+    opam init --no-setup
+    opam switch set $INFER_OPAM_SWITCH --alias-of $OCAML_VERSION
+
+    eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
+
+    # install infer deps
+	opam pin add -k git lock 'https://github.com/rgrinberg/opam-lock'
+	opam lock --install < ${opamlock}
+  ";
+
+  meta = with stdenv.lib; {
+    description = "Opam dependencies for infer";
+    longDescription = ''
+      Dependencies opam/ocaml for static analysis tool infer.
+      Provided as a separate package to keep builds clean, since
+      both infer and facebook-clang-plugins depend on this.
+    '';
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ amar1729 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/analysis/infer-deps/opam.lock b/pkgs/development/tools/analysis/infer-deps/opam.lock
new file mode 100644
index 000000000000..f60868baf104
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer-deps/opam.lock
@@ -0,0 +1,83 @@
+ANSITerminal = 0.8
+atd = 1.12.0
+atdgen = 1.12.0
+base = v0.11.0
+base64 = 2.2.0
+bin_prot = v0.11.0
+biniou = 1.2.0
+camlp4 = 4.06+1
+camlzip = 1.07
+cmdliner = 1.0.2
+conf-aclocal = 1.0.0
+conf-autoconf = 0.1
+conf-m4 = 1
+conf-pkg-config = 1.0
+conf-sqlite3 = 1
+conf-which = 1
+conf-zlib = 1
+configurator = v0.11.0
+core = v0.11.0
+core_kernel = v0.11.0
+cppo = 1.6.4
+cppo_ocamlbuild = 1.6.0
+ctypes = 0.14.0
+easy-format = 1.3.1
+extlib-compat = 1.7.2
+fieldslib = v0.11.0
+integers = 0.2.2
+jane-street-headers = v0.11.0
+javalib = 2.3.4
+jbuilder = 1.0+beta20
+menhir = 20171222
+mtime = 1.1.0
+num = 1.1
+ocaml-compiler-libs = v0.11.0
+ocaml-migrate-parsetree = 1.0.9
+ocamlbuild = 0.12.0
+ocamlfind = 1.8.0
+octavius = 1.2.0
+ounit = 2.0.5
+parmap = 1.0-rc9
+parsexp = v0.11.0
+ppx_assert = v0.11.0
+ppx_base = v0.11.0
+ppx_bench = v0.11.0
+ppx_bin_prot = v0.11.0
+ppx_compare = v0.11.0
+ppx_custom_printf = v0.11.0
+ppx_derivers = 1.0
+ppx_deriving = 4.2.1
+ppx_enumerate = v0.11.0
+ppx_expect = v0.11.0
+ppx_fail = v0.11.0
+ppx_fields_conv = v0.11.0
+ppx_hash = v0.11.0
+ppx_here = v0.11.0
+ppx_inline_test = v0.11.0
+ppx_jane = v0.11.0
+ppx_js_style = v0.11.0
+ppx_let = v0.11.0
+ppx_optcomp = v0.11.0
+ppx_optional = v0.11.0
+ppx_pipebang = v0.11.0
+ppx_sexp_conv = v0.11.0
+ppx_sexp_message = v0.11.0
+ppx_sexp_value = v0.11.0
+ppx_tools = 5.1+4.06.0
+ppx_typerep_conv = v0.11.0
+ppx_variants_conv = v0.11.0
+ppxlib = 0.2.0
+re = 1.7.3
+result = 1.3
+sawja = 1.5.3
+sexplib = v0.11.0
+sexplib0 = v0.11.0
+spawn = v0.11.1
+splittable_random = v0.11.0
+sqlite3 = 4.3.2
+stdio = v0.11.0
+topkg = 0.9.1
+typerep = v0.11.0
+variantslib = v0.11.0
+xmlm = 1.3.0
+yojson = 1.4.1
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e0f3c1f8c77..7dbf50a00189 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8462,6 +8462,7 @@ in
   cppcheck = callPackage ../development/tools/analysis/cppcheck { };
 
   infer = callPackage ../development/tools/analysis/infer { };
+  infer-deps = callPackage ../development/tools/analysis/infer-deps { };
 
   cpplint = callPackage ../development/tools/analysis/cpplint { };
 
