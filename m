From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.yclade: init at 0.7.1
Date: Thu, 24 Sep 2026 10:48:25 +0000
Message-ID: <566475.patch.5e4d078853b5@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/5e4d078853b53622227f0cd78141e3ff1e318477
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/yclade
---
 .../python-modules/yclade/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/yclade/default.nix

diff --git a/pkgs/development/python-modules/yclade/default.nix b/pkgs/development/python-modules/yclade/default.nix
new file mode 100644
index 000000000000..8c652c735d58
--- /dev/null
+++ b/pkgs/development/python-modules/yclade/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  networkx,
+  platformdirs,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yclade";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "yclade";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aV//ZemTA3ZeEtV7H3slhQ0XDtaPyi49fgGujkIO5II=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    networkx
+    platformdirs
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "yclade" ];
+
+  meta = {
+    description = "Python library to determine Y DNA haplogroups from SNP data";
+    homepage = "https://github.com/DavidMStraub/yclade";
+    changelog = "https://github.com/DavidMStraub/yclade/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2261118a6bf..e2d1e3ec9186 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23503,6 +23503,8 @@ self: super: with self; {
 
   yaxmldiff = callPackage ../development/python-modules/yaxmldiff { };
 
+  yclade = callPackage ../development/python-modules/yclade { };
+
   ydata-profiling = callPackage ../development/python-modules/ydata-profiling { };
 
   ydiff = callPackage ../development/python-modules/ydiff { };
