From: "nana abeka otoo" <abekaotoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.prosemble: init at 2.1.0
Date: Sat, 16 May 2026 12:53:17 +0000
Message-ID: <520903.patch.a769be639b77@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/a769be639b77c8efaf1e6f5d08e17d6c2d7146a8
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516125317.VvUVBXGCq7DNmm9r8OHPvmfbAdOaJNmCbvB46Ax-nJE@z>

---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/prosemble/default.nix      | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/prosemble/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d538c95a02a..f0d44079ea4d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19116,6 +19116,12 @@
     github = "Naora";
     githubId = 2221163;
   };
+  naotoo1 = {
+    name = "Nana Abeka Otoo";
+    email = "nanaabekaotoo@gmail.com";
+    github = "naotoo1";
+    githubId = 82911284;
+  };
   naphta = {
     github = "naphta";
     githubId = 6709831;
diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
new file mode 100644
index 000000000000..b5c534987adf
--- /dev/null
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # Build
+  setuptools,
+  setuptools-scm,
+  # Runtime
+  numpy,
+  scikit-learn,
+  matplotlib,
+  # Optional (JAX)
+  jax,
+  jaxlib,
+  chex,
+  optax,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "prosemble";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "naotoo1";
+    repo = "prosemble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OpaUPOfiX5fCEOijUTn/o/fpYKy5g54fZzuMX8BKKE4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    scikit-learn
+    matplotlib
+  ];
+
+  optional-dependencies = {
+    jax = [
+      jax
+      jaxlib
+      chex
+      optax
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jax
+    jaxlib
+    chex
+    optax
+  ];
+
+  disabledTestPaths = [
+    # Requires geomstats which is not packaged
+    "tests/test_riemannian_neural_gas.py"
+  ];
+
+  pythonImportsCheck = [
+    "prosemble"
+    "prosemble.models"
+    "prosemble.core"
+  ];
+
+  meta = {
+    description = "JAX-based prototype machine learning library";
+    homepage = "https://github.com/naotoo1/prosemble";
+    changelog = "https://github.com/naotoo1/prosemble/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ naotoo1 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1591754db31..efd0ea0750c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13059,6 +13059,8 @@ self: super: with self; {
 
   propka = callPackage ../development/python-modules/propka { };
 
+  prosemble = callPackage ../development/python-modules/prosemble { };
+
   prosemirror = callPackage ../development/python-modules/prosemirror { };
 
   protego = callPackage ../development/python-modules/protego { };
