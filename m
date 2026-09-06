From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mcap: init at 1.7.0
Date: Sun, 06 Sep 2026 00:15:57 +0000
Message-ID: <560364.patch.c5583aed6b23@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364/commits/c5583aed6b230f8f4995bf4eb0c2b7082fc8d973
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcap/default.nix           | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap/default.nix

diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
new file mode 100644
index 000000000000..aef69da728ff
--- /dev/null
+++ b/pkgs/development/python-modules/mcap/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  fetchurl,
+  lz4,
+  pytestCheckHook,
+  setuptools,
+  zstandard,
+}:
+
+buildPythonPackage (
+  finalAttrs:
+  let
+    fixturesRef = "refs/tags/releases/python/mcap/v${finalAttrs.version}";
+    # test fixtures are absent from sdist, but present in the monorepo under git-lfs
+    demo-mcap = fetchurl {
+      url = "https://media.githubusercontent.com/media/foxglove/mcap/${fixturesRef}/testdata/mcap/demo.mcap";
+      hash = "sha256-uQoK9EK/xqrzHXrgo2HwTSpO7MpxaPmRc5G3RpevXIw=";
+    };
+    one-message-mcap = fetchurl {
+      url = "https://media.githubusercontent.com/media/foxglove/mcap/${fixturesRef}/tests/conformance/data/OneMessage/OneMessage.mcap";
+      hash = "sha256-c7iBIzDJonJV270OSg66UH/d0X49YFyjUVYMHcyoW8s=";
+    };
+  in
+  {
+    pname = "mcap";
+    version = "1.7.0";
+    pyproject = true;
+
+    src = fetchPypi {
+      pname = "mcap";
+      inherit (finalAttrs) version;
+      hash = "sha256-Mwu4ivRfD4LgrzWAb+ap8H3DK60aiR8IrW+iC9cQmpU=";
+    };
+
+    build-system = [ setuptools ];
+
+    dependencies = [
+      lz4
+      zstandard
+    ];
+
+    nativeCheckInputs = [ pytestCheckHook ];
+
+    # these tests only run in passthru.tests.full because they require data from git-lfs
+    disabledTestPaths = [
+      "tests/test_read_crc_validation.py"
+      "tests/test_reader.py"
+    ];
+
+    pythonImportsCheck = [ "mcap" ];
+
+    passthru.tests = {
+      # the whole suite, with the fixtures placed where the tests expect them
+      # relative to their monorepo home at python/mcap/tests
+      full = finalAttrs.finalPackage.overrideAttrs (old: {
+        name = "${old.name}-tests-full";
+        disabledTestPaths = [ ];
+        preCheck = ''
+          mkdir -p python/mcap
+          mv tests python/mcap/tests
+          mkdir -p testdata/mcap tests/conformance/data/OneMessage
+          cp ${demo-mcap} testdata/mcap/demo.mcap
+          cp ${one-message-mcap} tests/conformance/data/OneMessage/OneMessage.mcap
+        '';
+      });
+    };
+
+    meta = {
+      description = "Python library for reading and writing MCAP log files";
+      homepage = "https://github.com/foxglove/mcap";
+      changelog = "https://github.com/foxglove/mcap/releases/tag/releases%2Fpython%2Fmcap%2Fv${finalAttrs.version}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ jfr ];
+    };
+  }
+)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..5db634849693 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10875,6 +10875,8 @@ self: super: with self; {
 
   mbstrdecoder = callPackage ../development/python-modules/mbstrdecoder { };
 
+  mcap = callPackage ../development/python-modules/mcap { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
