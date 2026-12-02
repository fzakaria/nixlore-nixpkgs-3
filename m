From: "flouffy0" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.quadrants: init at 1.4.0
Date: Wed, 02 Dec 2026 21:10:12 +0000
Message-ID: <596808.patch.52132155b177@nixpkgs.nixlore.dev>
In-Reply-To: <596808@nixpkgs.nixlore.dev>
References: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808/commits/52132155b1772844f3621b79b5ff36727782f3a1
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211012.Ge0aZkE-lOCt_E4m_bT0mz33-BxKkLZoJJQgFndOx8A@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/quadrants/default.nix      | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/quadrants/default.nix

diff --git a/pkgs/development/python-modules/quadrants/default.nix b/pkgs/development/python-modules/quadrants/default.nix
new file mode 100644
index 000000000000..5a31aaf533d2
--- /dev/null
+++ b/pkgs/development/python-modules/quadrants/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  stdenv,
+  autoPatchelfHook,
+  numpy,
+  colorama,
+  cffi,
+  dill,
+  pydantic,
+  rich,
+  setuptools,
+}:
+
+let
+  # quadrants is a Taichi fork that only publishes manylinux wheels; there is
+  # no source distribution. See https://pypi.org/project/quadrants/#files
+  interpreter = "cp${lib.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+
+  supportedInterpreters = [
+    "cp312"
+    "cp313"
+    "cp314"
+  ];
+
+  wheelPlatforms = {
+    x86_64-linux = "manylinux_2_27_x86_64.manylinux_2_28_x86_64";
+    aarch64-linux = "manylinux_2_27_aarch64.manylinux_2_34_aarch64";
+  };
+
+  hashes = {
+    x86_64-linux = {
+      cp312 = "sha256-hE1gqtzM2JR8j9FMn6JZMqsqquN8ClKlQia14cr+qsU=";
+      cp313 = "sha256-EAuHGzFMRJ9PFq8dLpBwFxmUiRxGPDsaeSi3VZ8Mkek=";
+      cp314 = "sha256-aREgsQ4QG+ILL1KGoKoxM1/9qNUI2NCRAPLdxp9MMRk=";
+    };
+    aarch64-linux = {
+      cp312 = "sha256-9dAPUvj7R+F9Hmd1+mO67/eC5tgc/ukiFI2owSry7gQ=";
+      cp313 = "sha256-CbO8g+fcwL5gfQf3kWJddf9u8WvjCI6UBOlJA8CtG8k=";
+      cp314 = "sha256-N/zkvsBgDsdko9wkzFSxl/ZmjIYvutc2nUjVk6wQLZY=";
+    };
+  };
+
+  wheelPlatform = wheelPlatforms.${stdenv.hostPlatform.system} or null;
+
+  supported = wheelPlatform != null && builtins.elem interpreter supportedInterpreters;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "quadrants";
+  version = "1.4.0";
+  format = "wheel";
+
+  # Upstream ships no wheel for Python < 3.12 or outside these two Linux
+  # platforms.
+  disabled = !supported;
+
+  src =
+    if supported then
+      fetchPypi {
+        inherit (finalAttrs) pname version;
+        format = "wheel";
+        dist = interpreter;
+        python = interpreter;
+        abi = interpreter;
+        platform = wheelPlatform;
+        hash = hashes.${stdenv.hostPlatform.system}.${interpreter};
+      }
+    else
+      null;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  dependencies = [
+    numpy
+    colorama
+    cffi
+    dill
+    pydantic
+    rich
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "quadrants" ];
+
+  meta = {
+    description = "Compiler for high-performance physics simulation, forked from Taichi";
+    homepage = "https://github.com/Genesis-Embodied-AI/quadrants";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.flouffy0 ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 640079e672a1..36a2a856d8cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18250,6 +18250,8 @@ self: super: with self; {
 
   quadprog = callPackage ../development/python-modules/quadprog { };
 
+  quadrants = callPackage ../development/python-modules/quadrants { };
+
   qualysclient = callPackage ../development/python-modules/qualysclient { };
 
   quandl = callPackage ../development/python-modules/quandl { };
