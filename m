From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/39] bandit: 0.16.0 -> 1.4.0
Date: Tue, 12 Dec 2017 15:17:43 +0000
Message-ID: <32602.patch.75e792ceaf5e@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/75e792ceaf5e0ab5fbfc69b18eb6163dfacc1c97
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bandit/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +--------
 2 files changed, 42 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/bandit/default.nix

diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
new file mode 100644
index 000000000000..d01f192375fd
--- /dev/null
+++ b/pkgs/development/python-modules/bandit/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonPackage, isPy33, isPyPy, fetchPypi, python
+, pbr
+, six
+, pyyaml
+, appdirs
+, stevedore
+, beautifulsoup4
+, oslosphinx
+, testtools
+, testscenarios
+, testrepository
+, fixtures
+, mock
+, GitPython
+, git
+}:
+buildPythonPackage rec {
+  pname = "bandit";
+  version = "1.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m5bm42120zyazky4k0lp3d9r0jwhjmp6sb108xfr0vz952p15yb";
+  };
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  propagatedBuildInputs = [ pbr six pyyaml appdirs stevedore GitPython git ];
+  checkInputs = [ beautifulsoup4 oslosphinx testtools testscenarios
+                              testrepository fixtures mock ];
+  postPatch = ''
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+  '';
+  meta = with lib;{
+    homepage = https://github.com/openstack/bandit;
+    description = "Python AST-based static analyzer from OpenStack Security Group";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bacb8c45a41..672651fc0949 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12811,24 +12811,7 @@ in {
 
   os-testr = callPackage ../development/python-modules/os-testr { };
 
-  bandit = buildPythonPackage rec {
-    name = "bandit-${version}";
-    version = "0.16.1";
-    disabled = isPy33;
-    doCheck = !isPyPy; # a test fails
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/b/bandit/${name}.tar.gz";
-      sha256 = "0qd9kxknac5n5xfl5zjnlmk6jr94krkcx29zgyna8p9lyb828hsk";
-    };
-
-    propagatedBuildInputs = with self; [ pbr six pyyaml appdirs stevedore ];
-    buildInputs = with self; [ beautifulsoup4 oslosphinx testtools testscenarios
-                               testrepository fixtures mock ];
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-  };
+  bandit = callPackage ../development/python-modules/bandit { };
 
   oslo-serialization = buildPythonPackage rec {
     pname = "oslo.serialization";
