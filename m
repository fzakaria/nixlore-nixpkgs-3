From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] substituteInPlace instead of a patch in pymc3
Date: Sat, 28 Apr 2018 19:12:47 +0000
Message-ID: <39660.patch.fecd36653743@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/fecd36653743bfd6a754a09d40d995b1c7d105c9
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymc3/0001-strip-pytest-cov.patch               | 13 -------------
 pkgs/development/python-modules/pymc3/default.nix   |  7 ++++++-
 2 files changed, 6 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch

diff --git a/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch b/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
deleted file mode 100644
index e4bdf79d6ee0..000000000000
--- a/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 582214b..db6a410 100755
---- a/setup.py
-+++ b/setup.py
-@@ -38,7 +38,7 @@ with open(REQUIREMENTS_FILE) as f:
- if sys.version_info < (3, 4):
-     install_reqs.append('enum34')
-
--test_reqs = ['pytest', 'pytest-cov']
-+test_reqs = ['pytest'] # no need for test coverage info in Nix builds
- if sys.version_info[0] == 2:  # py3 has mock in stdlib
-     test_reqs.append('mock')
-
diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
index 00d9282d91b4..efc5d3f7e269 100644
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -23,7 +23,12 @@ buildPythonPackage rec {
     sha256 = "0hpzhkpv7sbwkcva7x914yvzcf1d1a952ynbcx6mvlgv5lqghc39";
   };
 
-  patches = [ ./0001-strip-pytest-cov.patch ];
+  # No need for coverage stats in Nix builds
+  postPatch = ''
+    substituteInPlace setup.py --replace \
+      "test_reqs = ['pytest', 'pytest-cov']" \
+      "test_reqs = ['pytest']"
+  '';
 
   propagatedBuildInputs = [
     Theano
