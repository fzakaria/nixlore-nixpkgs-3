From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.xacro: init at 2.1.1
Date: Wed, 02 Dec 2026 21:10:11 +0000
Message-ID: <596808.patch.e44be882b93c@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/e44be882b93c67483f448e0d20c73803ae00cbf9
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/xacro/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/xacro/default.nix

diff --git a/pkgs/development/python-modules/xacro/default.nix b/pkgs/development/python-modules/xacro/default.nix
new file mode 100644
index 000000000000..2ecdc25909c8
--- /dev/null
+++ b/pkgs/development/python-modules/xacro/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xacro";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros";
+    repo = "xacro";
+    tag = finalAttrs.version;
+    hash = "sha256-xYFwVM5qpy2/cYKtcf/v5sSlL2e/taIC4IQ48ZiRxiw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # The GitHub tarball has no .git directory for setuptools-scm to read.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies = [ pyyaml ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # The test suite resolves its fixtures relative to the test directory and
+  # invokes the ``xacro`` console script.
+  preCheck = ''
+    cd test
+    export PATH="$out/bin:$PATH"
+  '';
+
+  disabledTests = [
+    # Needs ament_index_python, which is not packaged in nixpkgs.
+    "test_pr2"
+    "test_substitution_args_find"
+  ];
+
+  pythonImportsCheck = [ "xacro" ];
+
+  meta = {
+    description = "Macro language for XML, used to simplify robot descriptions";
+    homepage = "https://github.com/ros/xacro";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.fluffy-den ];
+    mainProgram = "xacro";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..994f8d0ca5dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23295,6 +23295,8 @@ self: super: with self; {
 
   x690 = callPackage ../development/python-modules/x690 { };
 
+  xacro = callPackage ../development/python-modules/xacro { };
+
   xapian = callPackage ../development/python-modules/xapian { inherit (pkgs) xapian; };
 
   xarray = callPackage ../development/python-modules/xarray { };
