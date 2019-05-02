From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] pythonPackages.enolib: init at 0.5.1
Date: Thu, 02 May 2019 16:24:02 +0000
Message-ID: <60775.patch.3d8caaa8c383@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/3d8caaa8c3832a59e54af68f6917419b057d855b
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/enolib/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/enolib/default.nix

diff --git a/pkgs/development/python-modules/enolib/default.nix b/pkgs/development/python-modules/enolib/default.nix
new file mode 100644
index 000000000000..80eb8b80556f
--- /dev/null
+++ b/pkgs/development/python-modules/enolib/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage, fetchFromGitHub, lib
+, pytest, pytestcov, hypothesis, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "enolib";
+  version = "0.5.1";
+
+  # Tests are missing in PyPi
+  src = fetchFromGitHub {
+    owner = "eno-lang";
+    repo = "enolib";
+    rev = "v${version}";
+    sha256 = "0smz9f63az9ndknc62kxaj7y04mkidn3dd2dndr177pp3ywbrmsg";
+  };
+
+  # The repository contains the code for all languages.
+  # We keep only Python
+  patchPhase = ''
+    find . ! -name 'python' ! -path . -maxdepth 1 -exec rm -rf {} +
+    mv python/* .
+    rm -rf python
+  '';
+
+  checkInputs=[pytest pytestcov hypothesis pyyaml];
+  checkPhase="pytest";
+
+  meta = with lib; {
+    description = "Python version of the cross-language eno standard library";
+    license = licenses.mit;
+    homepage = https://eno-lang.org/enolib/;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be07da404828..ddd68e1899a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1859,6 +1859,8 @@ in {
 
   elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
 
+  enolib = callPackage ../development/python-modules/enolib { };
+
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
   enzyme = callPackage ../development/python-modules/enzyme {};
