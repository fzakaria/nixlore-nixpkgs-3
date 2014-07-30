From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add merlin (ocaml improvement engine for emacs / vim)
Date: Wed, 30 Jul 2014 08:24:56 +0000
Message-ID: <3404.patch.9973b94d287c@nixpkgs.nixlore.dev>
In-Reply-To: <3404@nixpkgs.nixlore.dev>
References: <3404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3404/commits/9973b94d287cb8e190c9a9fc32adb1a9e7e218e5
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/merlin/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/merlin/default.nix

diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
new file mode 100644
index 000000000000..91fcd02d4612
--- /dev/null
+++ b/pkgs/development/tools/ocaml/merlin/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, ocaml, findlib, menhir, yojson }:
+
+stdenv.mkDerivation {
+  name = "merlin-1.6";
+
+  src = fetchurl {
+    url = https://github.com/the-lambda-church/merlin/archive/v1.6.tar.gz;
+    sha256 = "0wq75hgffaszazrhkl0nfjxgx8bvazi2sjannd8q64hvax8hxzcy";
+  };
+
+  createFindlibDestdir = true;
+
+  prefixKey = "--prefix ";
+
+  buildInputs = [ ocaml findlib menhir yojson ];
+
+  meta = {
+    homepage = https://the-lambda-church.github.io/merlin;
+    description = "An assistant for editing OCaml code";
+    license = stdenv.lib.licenses.mit;
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ gal_bolle ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a77343995df..9b978c235c9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3211,6 +3211,8 @@ let
 
     menhir = callPackage ../development/ocaml-modules/menhir { };
 
+    merlin = callPackage ../development/tools/ocaml/merlin { };
+
     mldonkey = callPackage ../applications/networking/p2p/mldonkey { };
 
     mlgmp =  callPackage ../development/ocaml-modules/mlgmp { };
