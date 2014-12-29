From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] Adds ocaml-ojquery-0.1
Date: Mon, 29 Dec 2014 00:25:43 +0000
Message-ID: <5496.patch.0f05b01dce38@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/0f05b01dce3869ccb6c99003daec8b0f5f7023bf
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jQuery Binding for Eliom

Homepage: http://ocsigen.org/ojquery/
---
 .../ocaml-modules/ojquery/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ojquery/default.nix

diff --git a/pkgs/development/ocaml-modules/ojquery/default.nix b/pkgs/development/ocaml-modules/ojquery/default.nix
new file mode 100644
index 000000000000..c048f62e89ca
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ojquery/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, ocaml, findlib, js_of_ocaml, camlp4 }:
+
+stdenv.mkDerivation rec {
+  version = "0.1";
+  name = "ocaml-ojquery-${version}";
+  src = fetchgit {
+    url = https://github.com/ocsigen/ojquery.git;
+    rev = "refs/tags/${version}";
+    sha256 = "1x3cidxxjyw0g7afvczdy6chw3nxb0dcz2psgxchqgv34dcwf0l0";
+  };
+
+  buildInputs = [ ocaml findlib ];
+  propagatedBuildInputs = [ js_of_ocaml camlp4 ];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "jQuery Binding for Eliom";
+    homepage = http://ocsigen.org/ojquery/;
+    license = stdenv.lib.licenses.lgpl3;
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30573b4aff91..813ae9799fe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3772,6 +3772,8 @@ let
 
     ocsigen_server = callPackage ../development/ocaml-modules/ocsigen-server { };
 
+    ojquery = callPackage ../development/ocaml-modules/ojquery { };
+
     otfm = callPackage ../development/ocaml-modules/otfm { };
 
     ounit = callPackage ../development/ocaml-modules/ounit { };
