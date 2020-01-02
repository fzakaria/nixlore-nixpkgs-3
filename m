From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mparser-comby: init at 8de1895f6f4e48e19280ec37f3e
Date: Thu, 02 Jan 2020 16:28:08 +0000
Message-ID: <76828.patch.b4d8ffe2bced@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828/commits/b4d8ffe2bcedcb2b055504acf5296ab60306ac23
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mparser/comby.nix           | 27 +++++++++++++++++++
 .../development/tools/ocaml/comby/default.nix |  4 +--
 pkgs/top-level/ocaml-packages.nix             |  1 +
 3 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/mparser/comby.nix

diff --git a/pkgs/development/ocaml-modules/mparser/comby.nix b/pkgs/development/ocaml-modules/mparser/comby.nix
new file mode 100644
index 000000000000..e96dfc4bb460
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mparser/comby.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchzip, ocaml, findlib, ocamlbuild, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  name = "ocaml${ocaml.version}-mparser-1.2.3";
+  src = fetchFromGitHub {
+    owner = "comby-tools";
+    repo = "mparser";
+    rev = "8de1895f6f4e48e19280ec37f3ec29776363d411";
+    sha256 = "1h09x5xw70wl0jiwyga7dbwl9bh4ai7dn91z9zyzyn5aqw3cgr62";
+  };
+
+  buildInputs = [ ocaml findlib ocamlbuild ];
+
+  configurePhase = "ocaml setup.ml -configure";
+  buildPhase = "ocaml setup.ml -build";
+  installPhase = "ocaml setup.ml -install";
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "A simple monadic parser combinator OCaml library";
+    license = lib.licenses.lgpl21Plus;
+    homepage = "https://github.com/cakeplus/mparser";
+    maintainers = [ lib.maintainers.vbgl ];
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/development/tools/ocaml/comby/default.nix b/pkgs/development/tools/ocaml/comby/default.nix
index 7c999f6ca37c..a3226105524e 100644
--- a/pkgs/development/tools/ocaml/comby/default.nix
+++ b/pkgs/development/tools/ocaml/comby/default.nix
@@ -9,7 +9,7 @@
 , core
 , hack_parallel
 , ocaml_lwt
-, mparser
+, mparser-comby
 , opium
 , patdiff
 , ppx_deriving_yojson
@@ -41,7 +41,7 @@ buildDunePackage rec {
     core
     hack_parallel
     ocaml_lwt
-    mparser
+    mparser-comby
     opium
     patdiff
     ppx_deriving_yojson
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ce6fc9962143..439964585a19 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -707,6 +707,7 @@ let
     mmap =  callPackage ../development/ocaml-modules/mmap { };
 
     mparser =  callPackage ../development/ocaml-modules/mparser { };
+    mparser-comby =  callPackage ../development/ocaml-modules/mparser/comby.nix { };
 
     mtime =  callPackage ../development/ocaml-modules/mtime { };
 
