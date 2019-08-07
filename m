From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsolver: init at 4.1
Date: Wed, 07 Aug 2019 17:38:58 +0000
Message-ID: <66287.patch.378228397817@nixpkgs.nixlore.dev>
In-Reply-To: <66287@nixpkgs.nixlore.dev>
References: <66287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66287/commits/378228397817a31563b5576db3098514dd313de8
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pgsolver/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pgsolver/default.nix

diff --git a/pkgs/development/ocaml-modules/pgsolver/default.nix b/pkgs/development/ocaml-modules/pgsolver/default.nix
new file mode 100644
index 000000000000..df4b103196aa
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pgsolver/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, buildOasisPackage, ounit, minisat, tcslib, ocaml-sat-solvers, num, ocaml_extlib }:
+
+buildOasisPackage rec {
+  pname = "pgsolver";
+  version = "4.1";
+
+  minimumSupportedOCamlVersion = "4.03.0";
+
+  src = fetchFromGitHub {
+    owner  = "tcsprojects";
+    repo   = "pgsolver";
+    rev    = "v${version}";
+    sha256 = "16skrn8qql9djpray25xv66rjgfl20js5wqnxyq1763nmyizyj8a";
+  };
+
+  buildInputs = [ ounit ];
+  propagatedBuildInputs = [ num tcslib ocaml_extlib ocaml-sat-solvers minisat ];
+
+  meta = {
+    homepage = https://github.com/tcsprojects/pgsolver;
+    description = "A collection of tools for generating, manipulating and - most of all - solving parity games";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mgttlinger ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 525f417a5b4c..b5ec6ed335b2 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -577,6 +577,8 @@ let
 
     ounit = callPackage ../development/ocaml-modules/ounit { };
 
+    pgsolver = callPackage ../development/ocaml-modules/pgsolver { };
+
     piqi = callPackage ../development/ocaml-modules/piqi {
       base64 = base64_2;
     };
