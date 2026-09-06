From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mcap: init at 1.7.0
Date: Sun, 06 Sep 2026 00:15:57 +0000
Message-ID: <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364/commits/bd1f182e4e2e91212401ebe4054cfc58dcaf64ac
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: GueLaKais <koroyeldiores@gmail.com>
---
 .../python-modules/mcap/default.nix           | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap/default.nix

diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
new file mode 100644
index 000000000000..23b798206e8f
--- /dev/null
+++ b/pkgs/development/python-modules/mcap/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lz4,
+  pytestCheckHook,
+  setuptools,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap/v${finalAttrs.version}";
+    # the test fixtures live outside python/mcap in the monorepo, under git-lfs
+    fetchLFS = true;
+    sparseCheckout = [
+      "python/mcap"
+      "testdata/mcap"
+      "tests/conformance/data/OneMessage"
+    ];
+    hash = "sha256-PAPVrrdbO/tNxzdLXVbAkPQJW7B2HhMy+9bj3RvNONk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/mcap";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lz4
+    zstandard
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mcap" ];
+
+  meta = {
+    description = "Python library for reading and writing MCAP log files";
+    homepage = "https://mcap.dev/";
+    downloadPage = "https://github.com/foxglove/mcap/tree/main/python/mcap";
+    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      guelakais
+      jfr
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..68e4264de3b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10877,6 +10877,8 @@ self: super: with self; {
 
   mbstrdecoder = callPackage ../development/python-modules/mbstrdecoder { };
 
+  mcap = callPackage ../development/python-modules/mcap { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
