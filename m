From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.selfies: disable test failing with rdkit 2026.09
Date: Sat, 24 Oct 2026 10:51:37 +0000
Message-ID: <578277.patch.5fc694109563@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/5fc694109563424779938ac49a93ee8a0194647f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/selfies/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
index e6aecd42b342..fee43d934925 100644
--- a/pkgs/development/python-modules/selfies/default.nix
+++ b/pkgs/development/python-modules/selfies/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage (finalAttrs: {
     rdkit
   ];
 
+  disabledTestPaths = [
+    # AssertionError: roundtrip of a large macrocycle fails (since rdkit 2026.09)
+    "tests/test_on_datasets.py::test_roundtrip_translation[test_path8]"
+  ];
+
   pythonImportsCheck = [ "selfies" ];
 
   meta = {
