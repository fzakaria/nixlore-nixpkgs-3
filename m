From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml adding deriving
Date: Mon, 17 Jun 2013 10:35:07 +0000
Message-ID: <639.patch.f6724be6834a@nixpkgs.nixlore.dev>
In-Reply-To: <639@nixpkgs.nixlore.dev>
References: <639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/639/commits/f6724be6834aefbe452cf099a3c51ccb5296b7ec
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/derivivg/default.nix          | 72 +++++++++++++++++++
 pkgs/lib/misc.nix                             |  2 +
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/derivivg/default.nix

diff --git a/pkgs/development/tools/ocaml/derivivg/default.nix b/pkgs/development/tools/ocaml/derivivg/default.nix
new file mode 100644
index 000000000000..baa6bce4d432
--- /dev/null
+++ b/pkgs/development/tools/ocaml/derivivg/default.nix
@@ -0,0 +1,72 @@
+{stdenv, fetchurl, zlib, ocaml, findlib, ncurses
+, versionedDerivation, unzip
+, version ?
+    let match = {
+      "ocaml-3.10.0" = "for-3.10.0";
+      "ocaml-3.12.1" = "for-3.12.1";
+    }; in stdenv.lib.maybeAttr ocaml.name (throw "no matching source of ocaml-deriving for ocaml version: ${ocaml.name}") match
+}:
+
+/*
+Usage example:
+
+== main.ml ==
+type t = | A | B
+  deriving (Show)
+
+print_string (Show.show<t> (A));;
+==
+
+ocamlopt -pp $out/bin/deriving -I $d/lib -I $d/syntax nums.cmxa show.cmx main.ml
+*/
+
+versionedDerivation "ocaml-deriving" version {
+
+  "for-3.10.0" = {
+    name = "deriving-0.1.1a";
+      # ocaml: 3.10.0
+    src = fetchurl {
+      url = https://deriving.googlecode.com/files/deriving-0.1.1a.tar.gz;
+      sha256 = "0ppmqhc23kccfjn3cnd9n205ky627ni8f5djf8sppmc3lc1m97mb";
+    };
+  };
+
+  "for-3.12.1" = {
+    name = "deriving-more-recent";
+
+    # https://github.com/jaked/deriving
+    src = fetchurl {
+      name = "for-3.12.0.zip";
+      url = https://codeload.github.com/jaked/deriving/zip/c7b9cea3eb4bbfb9e09673faf725f70247c9df78;
+      sha256 = "1zrmpqb5lsjmizqs68czmfpsbz9hz30pf97w11kkby175hhj84gi";
+    };
+
+    buildInputs = [ unzip ];
+  };
+
+}
+{
+  buildInputs = [ocaml findlib];
+
+  installPhase = ''
+    # not all tests compile !?
+    # (cd tests; make)
+
+    ensureDir $out/bin
+    cp -a lib $out/
+    cp -a syntax $out
+
+    # this allows -pp deriving
+    ln -s $out/syntax/deriving $out/bin/deriving
+  '';
+
+  meta = {
+    homepage = "https://code.google.com/p/deriving/source/checkout";
+    description = "A library of cryptographic primitives for OCaml";
+    license = stdenv.lib.licenses.mit;
+    platforms = ocaml.meta.platforms;
+    maintainers = [
+      stdenv.lib.maintainers.z77z
+    ];
+  };
+}
diff --git a/pkgs/lib/misc.nix b/pkgs/lib/misc.nix
index 0f4c0d0de953..4d887ca2c7cd 100644
--- a/pkgs/lib/misc.nix
+++ b/pkgs/lib/misc.nix
@@ -315,6 +315,8 @@ rec {
       )
     ];
   mergeAttrsByFuncDefaults = foldl mergeAttrByFunc { inherit mergeAttrBy; };
+  mergeAttrsByFuncDefaultsClean = list: removeAttrs (mergeAttrsByFuncDefaults list) ["mergeAttrBy"];
+
   # merge attrs based on version key into mkDerivation args, see mergeAttrBy to learn about smart merge defaults
   #
   # This function is best explained by an example:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60cdaa237b1e..ccfd164a0c57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2693,6 +2693,8 @@ let
 
     cryptokit = callPackage ../development/ocaml-modules/cryptokit { };
 
+    deriving = callPackage ../development/tools/ocaml/derivivg { };
+
     findlib = callPackage ../development/tools/ocaml/findlib { };
 
     gmetadom = callPackage ../development/ocaml-modules/gmetadom { };
