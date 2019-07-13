From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.persim: init at 0.0.9
Date: Sat, 13 Jul 2019 00:39:56 +0000
Message-ID: <64689.patch.0fe9503fe9ab@nixpkgs.nixlore.dev>
In-Reply-To: <64689@nixpkgs.nixlore.dev>
References: <64689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64689/commits/0fe9503fe9aba1f023b38c42bd29def5b564888c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/persim/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/persim/default.nix

diff --git a/pkgs/development/python-modules/persim/default.nix b/pkgs/development/python-modules/persim/default.nix
new file mode 100644
index 000000000000..12bfddb3deb2
--- /dev/null
+++ b/pkgs/development/python-modules/persim/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, scikitlearn
+, numpy
+, matplotlib
+, scipy
+, hopcroftkarp
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "persim";
+  version = "0.0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "52ce59856de25eec74c6f20951301b13e7d98c434e712d2225653e2087d54fbc";
+  };
+
+  propagatedBuildInputs = [
+    scikitlearn
+    numpy
+    matplotlib
+    scipy
+    hopcroftkarp
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    # specifically needed for darwin
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME/.matplotlib
+    echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
+
+    # ignore tests due to python 2.7 fail
+    pytest --ignore test/test_plots.py \
+           --ignore test/test_visuals.py
+  '';
+
+  meta = with lib; {
+    description = "Distances and representations of persistence diagrams";
+    homepage = https://persim.scikit-tda.org;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20b7d95adb24..0bde8dfaeffb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4703,6 +4703,8 @@ in {
 
   persistent = callPackage ../development/python-modules/persistent {};
 
+  persim = callPackage ../development/python-modules/persim { };
+
   xdot = callPackage ../development/python-modules/xdot { };
 
   zetup = callPackage ../development/python-modules/zetup { };
