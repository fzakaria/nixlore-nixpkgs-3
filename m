From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.pymc3: init at 3.2
Date: Sat, 28 Apr 2018 19:12:45 +0000
Message-ID: <39660.patch.f924077e7dd2@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/f924077e7dd243959aee6cee29170e4b22fdf5d1
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymc3/0001-strip-pytest-cov.patch         | 13 ++++
 .../python-modules/pymc3/default.nix          | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
 create mode 100644 pkgs/development/python-modules/pymc3/default.nix

diff --git a/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch b/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
new file mode 100644
index 000000000000..e4bdf79d6ee0
--- /dev/null
+++ b/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 582214b..db6a410 100755
+--- a/setup.py
++++ b/setup.py
+@@ -38,7 +38,7 @@ with open(REQUIREMENTS_FILE) as f:
+ if sys.version_info < (3, 4):
+     install_reqs.append('enum34')
+
+-test_reqs = ['pytest', 'pytest-cov']
++test_reqs = ['pytest'] # no need for test coverage info in Nix builds
+ if sys.version_info[0] == 2:  # py3 has mock in stdlib
+     test_reqs.append('mock')
+
diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
new file mode 100644
index 000000000000..00d9282d91b4
--- /dev/null
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, Theano
+, pandas
+, patsy
+, joblib
+, tqdm
+, six
+, h5py
+, pytest
+, nose
+, parameterized
+, matplotlib
+}:
+
+buildPythonPackage rec {
+  pname = "pymc3";
+  version = "3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hpzhkpv7sbwkcva7x914yvzcf1d1a952ynbcx6mvlgv5lqghc39";
+  };
+
+  patches = [ ./0001-strip-pytest-cov.patch ];
+
+  propagatedBuildInputs = [
+    Theano
+    pandas
+    patsy
+    joblib
+    tqdm
+    six
+    h5py
+  ];
+
+  checkInputs = [
+    pytest
+    nose
+    parameterized
+  ];
+
+  # The test suite is computationally intensive and test failures are not
+  # indicative for package usability hence tests are disabled by default.
+  doCheck = false;
+
+  # For some reason tests are run as a part of the *install* phase if enabled.
+  # Theano writes compiled code to ~/.theano hence we set $HOME.
+  preInstall = "export HOME=$(mktemp -d)";
+  postInstall = "rm -rf $HOME";
+
+  meta = {
+    description = "Bayesian estimation, particularly using Markov chain Monte Carlo (MCMC)";
+    homepage = http://github.com/pymc-devs/pymc3;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ilya-kolpakov ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 321a237bcb05..4ec2045313ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10135,6 +10135,8 @@ in {
 
   pygraphviz = callPackage ../development/python-modules/pygraphviz { };
 
+  pymc3 = callPackage ../development/python-modules/pymc3 { };
+
   pympler = buildPythonPackage rec {
     pname = "Pympler";
     version = "0.4.3";
