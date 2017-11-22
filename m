From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightgbm: init at 2.0.10
Date: Wed, 22 Nov 2017 23:04:10 +0000
Message-ID: <31954.patch.2cf95bb88b55@nixpkgs.nixlore.dev>
In-Reply-To: <31954@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954/commits/2cf95bb88b5510fb27ba9d9218d7871c32a4b7ea
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lightgbm/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/lightgbm/default.nix

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
new file mode 100644
index 000000000000..08e782e672d6
--- /dev/null
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, fetchPypi
+, cmake
+# Python deps
+, numpy
+, scipy
+, scikitlearn
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "lightgbm";
+  version = "2.0.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1f1drk3s9sfhscp3dvsxhrnn2ajhfrn65rz4gwl09lasy2b8s6wh";
+  };
+
+  propagatedBuildInputs = [ numpy scipy scikitlearn ];
+  buildInputs = [
+    cmake
+  ];
+
+  # The pypi package doesn't distribute the tests from the GitHub
+  # repository. It contains c++ tests which don't seem to wired up to
+  # `make check`.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A fast, distributed, high performance gradient boosting (GBDT, GBRT, GBM or MART) framework";
+    homepage = https://github.com/Microsoft/LightGBM;
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ teh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30433a509f4b..6f0b656b6754 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13340,6 +13340,8 @@ in {
 
   pecan = callPackage ../development/python-modules/pecan { };
 
+  lightgbm = callPackage ../development/python-modules/lightgbm { };
+
   kaitaistruct = callPackage ../development/python-modules/kaitaistruct { };
 
   Kajiki = buildPythonPackage rec {
