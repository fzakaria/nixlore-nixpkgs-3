From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.litedram: init at 2026.08
Date: Fri, 20 Nov 2026 02:45:35 +0000
Message-ID: <590718.patch.258ed45f95b6@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718/commits/258ed45f95b689d39cb41bd89209a9270e8f4e6b
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LiteX's DRAM controller and litedram_gen, which emits a standalone
controller in Verilog from a YAML description of a board's memory.
Adapted from the recipe in NixOS/nixpkgs#480895 at the current release.
Tests that need a VexRiscv CPU package, litex-boards or Verilator with
pexpect are disabled.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 .../python-modules/litedram/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/litedram/default.nix

diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
new file mode 100644
index 000000000000..a40f9463fab4
--- /dev/null
+++ b/pkgs/development/python-modules/litedram/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  litex,
+  pyyaml,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "litedram";
+  version = "2026.08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litedram";
+    tag = finalAttrs.version;
+    hash = "sha256-AsySWooAyTV1L6ottZqOXklq6hp6MO8ZQ5Cg/rPi3t0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    litex
+    pyyaml
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Need a VexRiscv CPU package, litex-boards, or Verilator and pexpect.
+    "test/test_examples.py"
+    "test/test_init.py::TestInit::test_ddr3"
+    "test/test_init.py::TestInit::test_ddr4"
+    "test/test_init.py::TestInit::test_sdr"
+    "test/test_lpddr4.py::VerilatorLPDDR4Tests"
+    "test/test_lpddr5.py::VerilatorLPDDR5Tests"
+  ];
+
+  pythonImportsCheck = [
+    "litedram"
+    "litedram.gen"
+  ];
+
+  meta = {
+    description = "Small footprint and configurable DRAM core";
+    homepage = "https://github.com/enjoy-digital/litedram";
+    changelog = "https://github.com/enjoy-digital/litedram/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ gonsolo ];
+    mainProgram = "litedram_gen";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fb7a5130906..b73425b73481 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10242,6 +10242,8 @@ self: super: with self; {
 
   litecli = callPackage ../development/python-modules/litecli { };
 
+  litedram = callPackage ../development/python-modules/litedram { };
+
   litellm = callPackage ../development/python-modules/litellm { };
 
   litellm-proxy-extras = callPackage ../development/python-modules/litellm-proxy-extras { };
