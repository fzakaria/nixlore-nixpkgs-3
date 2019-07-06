From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.wily: init at 1.12.2
Date: Sat, 06 Jul 2019 18:33:08 +0000
Message-ID: <64393.patch.55a3aa52c473@nixpkgs.nixlore.dev>
In-Reply-To: <64393@nixpkgs.nixlore.dev>
References: <64393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64393/commits/55a3aa52c473d81ff84f70e3c8657c90357d64aa
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wily/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/wily/default.nix

diff --git a/pkgs/development/python-modules/wily/default.nix b/pkgs/development/python-modules/wily/default.nix
new file mode 100644
index 000000000000..7011fc9f2911
--- /dev/null
+++ b/pkgs/development/python-modules/wily/default.nix
@@ -0,0 +1,24 @@
+{ lib, isPy3k, buildPythonPackage, fetchPypi, GitPython
+, tabulate, progress, click, plotly, colorlog, radon, dataclasses
+}:
+
+buildPythonPackage rec {
+  pname = "wily";
+  version = "1.12.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "193bs1h42bl23fca4fsmz3nbp5xj9mc0m9x61bfbfdml1kv10f71";
+  };
+
+  propagatedBuildInputs = [ GitPython tabulate progress click plotly colorlog radon ];
+
+  disabled = !isPy3k;
+
+  meta = with lib; {
+    description = "A command-line application for tracking, reporting on complexity of Python tests and applications";
+    homepage = https://github.com/tonybaloney/wily;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lnl7 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02431f96fad3..514e022b172b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5000,6 +5000,8 @@ in {
 
   webtest = callPackage ../development/python-modules/webtest { };
 
+  wily = callPackage ../development/python-modules/wily { };
+
   wsgiproxy2 = callPackage ../development/python-modules/wsgiproxy2 { };
 
   wurlitzer = callPackage ../development/python-modules/wurlitzer { };
