From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pynng: use properly pytestCheckHook
Date: Mon, 21 Dec 2026 22:05:16 +0000
Message-ID: <605735.patch.26367fc0fd2e@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/26367fc0fd2eba025f3975f127631d8b20a575ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220516.agK_C4kIDEpR-ss9dWw1DvQvVPwL8d_gAP9mDUhDuPo@z>

pytest and its plugins were listed as runtime dependencies, so the test
suite never ran.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/pynng/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
index 40834e556e0f..43d7d6b30601 100644
--- a/pkgs/development/python-modules/pynng/default.nix
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
   cffi,
   sniffio,
-  pytest,
+  pytestCheckHook,
   trio,
   pytest-trio,
   pytest-asyncio,
@@ -65,12 +65,21 @@ buildPythonPackage {
   dependencies = [
     cffi
     sniffio
-    pytest
     trio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
     pytest-trio
     pytest-asyncio
   ];
 
+  # The source tree shadows the installed package, which alone has the
+  # compiled _nng module the tests import.
+  preCheck = ''
+    rm -r pynng
+  '';
+
   pythonImportsCheck = [ "pynng" ];
 
   meta = {
