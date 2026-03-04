From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscipopt: init at 6.4.0
Date: Wed, 04 Mar 2026 13:05:24 +0000
Message-ID: <496557.patch.f14d888efb44@nixpkgs.nixlore.dev>
In-Reply-To: <496557@nixpkgs.nixlore.dev>
References: <496557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496557/commits/f14d888efb44bcc393f7eea94ebf4fadb6e5fc87
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scipopt/PySCIPOpt/releases/tag/v6.4.0
---
 .../python-modules/pyscipopt/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyscipopt/default.nix

diff --git a/pkgs/development/python-modules/pyscipopt/default.nix b/pkgs/development/python-modules/pyscipopt/default.nix
new file mode 100644
index 000000000000..9073203f55e2
--- /dev/null
+++ b/pkgs/development/python-modules/pyscipopt/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  numpy,
+  scipopt-scip,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyscipopt";
+  version = "6.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-VMuFHVvl7qubll9HP7qgt+pPc+7rW0AUQJShdbDfhY8=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [ numpy ];
+
+  buildInputs = [ scipopt-scip ];
+
+  pythonImportsCheck = [ "pyscipopt" ];
+
+  meta = {
+    description = "Python interface and modeling environment for SCIP";
+    homepage = "https://github.com/scipopt/PySCIPOpt";
+    changelog = "https://github.com/scipopt/PySCIPOpt/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilianar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1c43a826251..bee04086e3a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16584,6 +16584,8 @@ self: super: with self; {
 
   pyschlage = callPackage ../development/python-modules/pyschlage { };
 
+  pyscipopt = callPackage ../development/python-modules/pyscipopt { };
+
   pyscorpiontrack = callPackage ../development/python-modules/pyscorpiontrack { };
 
   pyscreenshot = callPackage ../development/python-modules/pyscreenshot { };
