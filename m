From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.selfies: disable another test failing with rdkit 2026.09
Date: Sat, 24 Oct 2026 10:51:39 +0000
Message-ID: <578277.patch.af34901a05e1@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/af34901a05e13dfafdb11c1aa28d167cdec14466
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 pkgs/development/python-modules/selfies/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
index fee43d934925..2bcad56a7fcc 100644
--- a/pkgs/development/python-modules/selfies/default.nix
+++ b/pkgs/development/python-modules/selfies/default.nix
@@ -29,7 +29,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = [
-    # AssertionError: roundtrip of a large macrocycle fails (since rdkit 2026.09)
+    # AssertionError: roundtrip of large macrocycles fails (since rdkit 2026.09)
+    "tests/test_on_datasets.py::test_roundtrip_translation[test_path4]"
     "tests/test_on_datasets.py::test_roundtrip_translation[test_path8]"
   ];
 
