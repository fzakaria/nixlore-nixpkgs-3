From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mcap: init at 1.7.0
Date: Sun, 06 Sep 2026 00:15:57 +0000
Message-ID: <560364.patch.845aa2bf05e8@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364/commits/845aa2bf05e88a3d8aacfb1bcfc6f6aec94c75da
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcap/default.nix           | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap/default.nix

diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
new file mode 100644
index 000000000000..2572936c6e1c
--- /dev/null
+++ b/pkgs/development/python-modules/mcap/default.nix
@@ -0,0 +1,66 @@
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
+    # The test fixtures from git-lfs are ~1KiB in size total, so the tests that need them
+    # do not need to be disabled. The files go where the tests expect them in the monorepo.
+    preCheck = ''
+      mkdir -p python/mcap
+      mv tests python/mcap/tests
+      mkdir -p testdata/mcap tests/conformance/data/OneMessage
+      cp ${demo-mcap} testdata/mcap/demo.mcap
+      cp ${one-message-mcap} tests/conformance/data/OneMessage/OneMessage.mcap
+    '';
+
+    pythonImportsCheck = [ "mcap" ];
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
