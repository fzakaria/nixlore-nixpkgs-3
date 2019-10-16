From: "Melanie Sigl" <melanie.sigl@fau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.confuse: init at 1.0.0
Date: Wed, 16 Oct 2019 21:12:11 +0000
Message-ID: <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
In-Reply-To: <71263@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263/commits/53ebe031dcf2bc14b607337043e172c0ffca4124
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 .../python-modules/confuse/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/confuse/default.nix

diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
new file mode 100644
index 000000000000..a59999f57a22
--- /dev/null
+++ b/pkgs/development/python-modules/confuse/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pyyaml
+, coverage
+, nose
+, nose-show-skipped
+, flake8
+, flake8-future-import
+, pep8-naming
+}:
+
+buildPythonPackage rec {
+  pname = "confuse";
+  version = "1.0.0";
+
+  # use fetchFromGitHub instead of fetchPypi because
+  # "test/__init__.py" is missing in MANIFEST.in
+  src = fetchFromGitHub {
+    owner = "beetbox";
+    repo = pname;
+    rev = "1619d3ac33d2959cd5f4aa9ad725935b790ad12f";
+    sha256 = "0my2f97da6d1l9xjg3i493xhngrx3d2n8i0hbb2la6d37i7kj5l2";
+  };
+
+  propagatedBuildInputs = [ pyyaml ];
+
+  checkInputs = [
+    pyyaml
+    coverage
+    nose
+    nose-show-skipped
+    flake8
+    flake8-future-import
+    pep8-naming
+  ];
+
+  checkPhase = ''
+  nosetests --with-coverage
+  nosetests
+  '';
+
+  meta = with lib; {
+    description = "Painless YAML config files for Python";
+    homepage = "https://github.com/beetbox/confuse";
+    maintainers = with maintainers; [ melsigl ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cae92a2c2fe..fbca9db16bc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1891,6 +1891,8 @@ in {
 
   kafka-python = callPackage ../development/python-modules/kafka-python {};
 
+  confuse = callPackage ../development/python-modules/confuse {};
+
   construct = callPackage ../development/python-modules/construct {};
 
   consul = callPackage ../development/python-modules/consul { };
