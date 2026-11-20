From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.litedram: skip only the tests that need litex-boards
Date: Fri, 20 Nov 2026 02:45:37 +0000
Message-ID: <590718.patch.5d75106b6481@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718/commits/5d75106b64818a403f133fb2366a983f2b7fabe9
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deselecting test_ddr3 by node id also dropped test_ddr3_dll_off and
test_ddr3_electrical_settings, whose names start the same.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 .../python-modules/litedram/default.nix           | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
index 68a6f744fb56..42df9b281c0d 100644
--- a/pkgs/development/python-modules/litedram/default.nix
+++ b/pkgs/development/python-modules/litedram/default.nix
@@ -29,6 +29,16 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
+  # These build boards from litex-boards, which depends on litedram; a deselect would also drop
+  # test_ddr3_dll_off and test_ddr3_electrical_settings, whose names start the same.
+  postPatch = ''
+    for t in sdr ddr3 ddr4; do
+      substituteInPlace test/test_init.py \
+        --replace-fail "    def test_$t(self):" "    @unittest.skip('needs litex-boards')
+        def test_$t(self):"
+    done
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -39,11 +49,8 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
-    # Need a VexRiscv CPU package, litex-boards, or Verilator and pexpect.
+    # Need a VexRiscv CPU package, or Verilator and pexpect.
     "test/test_examples.py"
-    "test/test_init.py::TestInit::test_ddr3"
-    "test/test_init.py::TestInit::test_ddr4"
-    "test/test_init.py::TestInit::test_sdr"
     "test/test_lpddr4.py::VerilatorLPDDR4Tests"
     "test/test_lpddr5.py::VerilatorLPDDR5Tests"
   ];
