From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.nsenter: init at 0.2.0
Date: Thu, 09 Apr 2020 09:52:38 +0000
Message-ID: <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
In-Reply-To: <84793@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793/commits/d70977dc29e581642f39ba82f172446e7cb7e5ba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nsenter/default.nix        | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/nsenter/default.nix

diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
new file mode 100644
index 000000000000..56d1c35179b7
--- /dev/null
+++ b/pkgs/development/python-modules/nsenter/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchPypi, contextlib2, flake8, pathlib, pythonOlder, pythonAtLeast }:
+
+buildPythonPackage rec {
+  pname = "nsenter";
+  version = "0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1jr5592pshzn0ck75xb4f8dmcya8vb7x8byp9j7991fy0g5ihsl7";
+  };
+
+  propagatedBuildInputs = [
+    contextlib2
+    flake8
+  ] ++ lib.optional (pythonOlder "3.4") [
+    pathlib
+  ];
+
+  prePatch = lib.optionalString (pythonAtLeast "3.4") ''
+    sed '/^pathlib$/d' -i requirements.txt # included in std since python 3.4
+  '' + ''
+    sed '/^argparse$/d' -i requirements.txt # included in std with python 2 and 3 for some time
+  '';
+
+  # there are none
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Enter kernel namespaces from Python";
+    homepage = "https://github.com/zalando/python-nsenter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ petabyteboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b47ce382bc8..98a4feb176a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -975,6 +975,8 @@ in {
 
   ntlm-auth = callPackage ../development/python-modules/ntlm-auth { };
 
+  nsenter = callPackage ../development/python-modules/nsenter { };
+
   nvchecker = callPackage ../development/python-modules/nvchecker { };
 
   numericalunits = callPackage ../development/python-modules/numericalunits { };
