From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clepy: 0.3.20 -> 0.3.23
Date: Sat, 16 Sep 2017 00:31:35 +0000
Message-ID: <29446.patch.954348178cd0@nixpkgs.nixlore.dev>
In-Reply-To: <29446@nixpkgs.nixlore.dev>
References: <29446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29446/commits/954348178cd01e52904f757cfa6fa57f39df6bdf
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clepy/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 17 +-------------
 2 files changed, 23 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/clepy/default.nix

diff --git a/pkgs/development/python-modules/clepy/default.nix b/pkgs/development/python-modules/clepy/default.nix
new file mode 100644
index 000000000000..9d3dd96dbc87
--- /dev/null
+++ b/pkgs/development/python-modules/clepy/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPythonPackage, fetchPypi, decorator, mock, nose }:
+
+buildPythonPackage rec {
+  pname = "clepy";
+  version = "0.3.23";
+  name  = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "14rbijbgkw3vxfbcdd1j4ff9qlk7drdd461bb4fznabjqvqd1r5d";
+  };
+
+  buildInputs = [ decorator nose mock ];
+  # no tests in module causing this bug https://github.com/pypa/setuptools/issues/613
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = http://code.google.com/p/clepy/;
+    description = "Utilities created by the Cleveland Python users group";
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc55c414aa05..521f8d32e0ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2802,22 +2802,7 @@ in {
 
   cligj = callPackage ../development/python-modules/cligj { };
 
-  clepy = buildPythonPackage rec {
-    name = "clepy-0.3.20";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/c/clepy/${name}.tar.gz";
-      sha256 = "16vibfxms5z4ld8gbkra6dkhqm2cc3jnn0fwp7mw70nlwxnmm51c";
-    };
-
-    buildInputs = with self; [ self.mock self.nose self.decorator ];
-
-    meta = {
-      homepage = http://code.google.com/p/clepy/;
-      description = "Utilities created by the Cleveland Python users group";
-    };
-  };
-
+  clepy = callPackage ../development/python-modules/clepy { };
 
   clientform = buildPythonPackage (rec {
     name = "clientform-0.2.10";
