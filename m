From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.yapps: init at 2.2.0
Date: Sat, 25 Apr 2026 13:03:11 +0000
Message-ID: <513364.patch.308052ec3dea@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364/commits/308052ec3dea2bf7a4839262928e24aa27381e94
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a parser generator required for LinuxCNC to compile.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 .../python-modules/yapps/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/yapps/default.nix

diff --git a/pkgs/development/python-modules/yapps/default.nix b/pkgs/development/python-modules/yapps/default.nix
new file mode 100644
index 000000000000..6ab2f8d3ac24
--- /dev/null
+++ b/pkgs/development/python-modules/yapps/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yapps2";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "smurfix";
+    repo = "yapps";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-v4LqxIt7pi3FAUs8ZkPJiJ9cUWn8Rx7+GLwS8OFOf8E=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [ setuptools ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "yapps" ];
+
+  meta = {
+    description = "Parser generator, written in Python, generates Python code";
+    homepage = "https://theory.stanford.edu/~amitp/yapps/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wucke13 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 093585a6c842..782f87d88d9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23531,6 +23531,8 @@ self: super: with self; {
 
   yappi = callPackage ../development/python-modules/yappi { };
 
+  yapps = callPackage ../development/python-modules/yapps { };
+
   yapsy = callPackage ../development/python-modules/yapsy { };
 
   yara-python = callPackage ../development/python-modules/yara-python { };
