From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Moving to fit name
Date: Wed, 07 Aug 2019 14:49:50 +0000
Message-ID: <66275.patch.20435b9080e6@nixpkgs.nixlore.dev>
In-Reply-To: <66275@nixpkgs.nixlore.dev>
References: <66275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66275/commits/20435b9080e61441ceae9bb5505f52f67a7069bd
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-sat-solvers/default.nix             | 24 +++++++++++++++++++
 .../ocaml-modules/sat-solvers/default.nix     | 24 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 3 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/sat-solvers/default.nix

diff --git a/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
new file mode 100644
index 000000000000..12f1440118af
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchFromGitHub, buildOasisPackage, minisat }:
+
+buildOasisPackage rec {
+  pname = "ocaml-sat-solvers";
+  version = "0.4";
+
+  minimumOCamlVersion = "4.03.0";
+
+  src = fetchFromGitHub {
+    owner  = "tcsprojects";
+    repo   = "ocaml-sat-solvers";
+    rev    = "v${version}";
+    sha256 = "1hxr16cyl1p1k1cik848mqrysq95wxmlykpm93a99pn55mp28938";
+  };
+
+  propagatedBuildInputs = [ minisat ];
+
+  meta = {
+    homepage = https://github.com/tcsprojects/ocaml-sat-solvers;
+    description = "SAT Solvers For OCaml";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mgttlinger ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/sat-solvers/default.nix b/pkgs/development/ocaml-modules/sat-solvers/default.nix
deleted file mode 100644
index 12f1440118af..000000000000
--- a/pkgs/development/ocaml-modules/sat-solvers/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, fetchFromGitHub, buildOasisPackage, minisat }:
-
-buildOasisPackage rec {
-  pname = "ocaml-sat-solvers";
-  version = "0.4";
-
-  minimumOCamlVersion = "4.03.0";
-
-  src = fetchFromGitHub {
-    owner  = "tcsprojects";
-    repo   = "ocaml-sat-solvers";
-    rev    = "v${version}";
-    sha256 = "1hxr16cyl1p1k1cik848mqrysq95wxmlykpm93a99pn55mp28938";
-  };
-
-  propagatedBuildInputs = [ minisat ];
-
-  meta = {
-    homepage = https://github.com/tcsprojects/ocaml-sat-solvers;
-    description = "SAT Solvers For OCaml";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mgttlinger ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 02a3ad4db87f..525f417a5b4c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -519,7 +519,7 @@ let
 
     pgocaml = callPackage ../development/ocaml-modules/pgocaml {};
 
-    ocaml_sat_solvers = callPackage ../development/ocaml-modules/sat-solvers { };
+    ocaml-sat-solvers = callPackage ../development/ocaml-modules/ocaml-sat-solvers { };
 
     ocamlscript = callPackage ../development/tools/ocaml/ocamlscript { };
 
