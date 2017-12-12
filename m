From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/39] reno: move to pythonPackages
Date: Tue, 12 Dec 2017 15:17:48 +0000
Message-ID: <32602.patch.9d3b8cf40b84@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/9d3b8cf40b84159675b89133991d360ac4e1b2ad
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reno/default.nix           | 37 +++++++++++++++++++
 pkgs/development/tools/reno/default.nix       | 27 --------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 40 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/reno/default.nix
 delete mode 100644 pkgs/development/tools/reno/default.nix

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
new file mode 100644
index 000000000000..72f8c9909ca8
--- /dev/null
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -0,0 +1,37 @@
+{ lib, fetchPypi, buildPythonPackage
+, pbr
+, six
+, pyyaml
+, dulwich
+, Babel
+, testtools
+, testscenarios
+, testrepository
+, gnupg
+, git
+}:
+
+buildPythonPackage rec {
+  pname = "reno";
+  version = "2.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cq6msiqx4g8azlwk8v6n0vvbngbqvjzskrq36dqkvcvaxaqc3py";
+  };
+
+  # Don't know how to make tests pass
+  ## dulwich.errors.NotGitRepository: No git repository was found at ./
+  doCheck = false;
+  checkInputs = [ testtools testscenarios testrepository gnupg git ];
+
+  propagatedBuildInputs = [ pbr six pyyaml dulwich ];
+  buildInputs = [ Babel ];
+
+  meta = with lib; {
+    description = "Release Notes Manager";
+    homepage    = http://docs.openstack.org/developer/reno/;
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ guillaumekoenig ];
+  };
+}
diff --git a/pkgs/development/tools/reno/default.nix b/pkgs/development/tools/reno/default.nix
deleted file mode 100644
index 4a162750e682..000000000000
--- a/pkgs/development/tools/reno/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchurl, pythonPackages }:
-
-with pythonPackages; buildPythonApplication rec {
-  name = "reno-${version}";
-  version = "2.6.0";
-
-  src = fetchurl {
-    url = "mirror://pypi/r/reno/${name}.tar.gz";
-    sha256 = "0cq6msiqx4g8azlwk8v6n0vvbngbqvjzskrq36dqkvcvaxaqc3py";
-  };
-
-  # Don't know how to make tests pass
-  doCheck = false;
-
-  # Nothing to strip (python files)
-  dontStrip = true;
-
-  propagatedBuildInputs = [ pbr six pyyaml dulwich ];
-  buildInputs = [ Babel ];
-
-  meta = with stdenv.lib; {
-    description = "Release Notes Manager";
-    homepage    = http://docs.openstack.org/developer/reno/;
-    license     = licenses.asl20;
-    maintainers = with maintainers; [ guillaumekoenig ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65ba8bbc190a..87cc237a05fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7626,7 +7626,7 @@ with pkgs;
 
   redo-sh = callPackage ../development/tools/build-managers/redo-sh { };
 
-  reno = callPackage ../development/tools/reno { };
+  reno = pythonPackages.reno;
 
   re2c = callPackage ../development/tools/parsing/re2c { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d60fe81c663..3adf3b7d9063 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13816,6 +13816,8 @@ in {
 
   oslo-config = callPackage ../development/python-modules/oslo-config { };
 
+  reno = callPackage ../development/python-modules/reno { };
+
   openstackdocstheme = callPackage ../development/python-modules/openstackdocstheme { };
 
   oslotest = buildPythonPackage rec {
