From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.cyseq: init at 0.1.4
Date: Thu, 31 Dec 2026 13:29:12 +0000
Message-ID: <609829.patch.fdeb1db79745@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/fdeb1db79745a141940aceec45a3ac7e84e1ca8a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/cyseq/default.nix          | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/cyseq/default.nix

diff --git a/pkgs/development/python-modules/cyseq/default.nix b/pkgs/development/python-modules/cyseq/default.nix
new file mode 100644
index 000000000000..1c953f75b406
--- /dev/null
+++ b/pkgs/development/python-modules/cyseq/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cyseq";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-7ZPZDEfyE37ky3CJ9jRbFknWP4ZHBzbpB2I4LJdfuo0=";
+  };
+
+  dontConfigure = true;
+
+  build-system = [
+    cython
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  # Prevent pytest from importing the uncompiled source tree instead of the installed Cython extension
+  preCheck = ''
+    rm -rf src
+  '';
+
+  pythonImportsCheck = [ "cyseq" ];
+
+  meta = {
+    description = "Cython version of ScanCode-toolkit's licensedcode.seq";
+    homepage = "https://github.com/aboutcode-org/cyseq";
+    changelog = "https://github.com/aboutcode-org/cyseq/blob/v${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b183fdeee765..7eeb23414591 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4091,6 +4091,8 @@ self: super: with self; {
 
   cyscale = callPackage ../development/python-modules/cyscale { };
 
+  cyseq = callPackage ../development/python-modules/cyseq { };
+
   cysignals = callPackage ../development/python-modules/cysignals { };
 
   cython = callPackage ../development/python-modules/cython { };
