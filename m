From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.pytest-helpers-namespace: init at 2017.11.11
Date: Sat, 25 Nov 2017 23:51:33 +0000
Message-ID: <32053.patch.c2710cb51e7e@nixpkgs.nixlore.dev>
In-Reply-To: <32053@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053/commits/c2710cb51e7efc734901b3c001e1c96d68f67daa
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest_helpers_namespace/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest_helpers_namespace/default.nix

diff --git a/pkgs/development/python-modules/pytest_helpers_namespace/default.nix b/pkgs/development/python-modules/pytest_helpers_namespace/default.nix
new file mode 100644
index 000000000000..e8a5893bb11c
--- /dev/null
+++ b/pkgs/development/python-modules/pytest_helpers_namespace/default.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPyPy,
+  pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-helpers-namespace";
+  version = "2017.11.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ihajp4k8vhc4njq7qsh1b22sy09sdwx5ad53x42lr7xfl76m1jy";
+  };
+
+  checkInputs = [ pytest ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/saltstack/pytest-helpers-namespace;
+    description = "This plugin provides a helpers namespace in pytest.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hyper_ch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ede4e81c82f5..da0f2f49f0a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3933,6 +3933,8 @@ in {
 
   pytest-expect = callPackage ../development/python-modules/pytest-expect { };
 
+  pytest-helpers-namespace = callPackage ../development/python-modules/pytest_helpers_namespace { };
+
   pytest-virtualenv = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "pytest-virtualenv";
