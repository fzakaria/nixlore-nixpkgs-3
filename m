From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] pythonPackages.pytest-runner: init at 4.4
Date: Thu, 23 May 2019 22:12:28 +0000
Message-ID: <61977.patch.57c80265c79f@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/57c80265c79f108fa528355bc2b572a234ab2ab1
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-runner/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-runner/default.nix

diff --git a/pkgs/development/python-modules/pytest-runner/default.nix b/pkgs/development/python-modules/pytest-runner/default.nix
new file mode 100644
index 000000000000..860ca4bf662c
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-runner/default.nix
@@ -0,0 +1,24 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, setuptools_scm
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-runner";
+  version = "4.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x0d9n40lsiphblbs61rdc0d5r31f6vh0vcahqdv0mffakbnrb80";
+  };
+
+  buildInputs = [ pytest setuptools_scm ];
+
+  meta = with stdenv.lib; {
+    license = licenses.mit;
+    homepage = https://github.com/pytest-dev/pytest-runner;
+    description = "Setup scripts can use pytest-runner to add setup.py test support for pytest runner";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81f29aa9c50b..94f55b72d39d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -804,6 +804,8 @@ in {
 
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
 
+  pytest-runner = callPackage ../development/python-modules/pytest-runner { };
+
   pytest-tornado = callPackage ../development/python-modules/pytest-tornado { };
 
   python-binance = callPackage ../development/python-modules/python-binance { };
