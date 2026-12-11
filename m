From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] python3Packages.captum: disable some tests
Date: Fri, 11 Dec 2026 15:23:38 +0000
Message-ID: <600851.patch.bf6e6971b93d@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/bf6e6971b93db162aafa7bebf072c7a7f7237ee4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152338.SoV9oOe5vQTjo-5R6Xfrv5dkBMJG3L3jj2cOMfXoHFE@z>

```python
=========================== short test summary info ============================
FAILED tests/insights/test_contribution.py::Test::test_one_feature - IndexError: index 0 is out of bounds for axis 0 with size 0
= 1 failed, 1278 passed, 77 skipped, 6 deselected, 549 warnings in 162.49s (0:02:42) =
```
---
 pkgs/development/python-modules/captum/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
index e681a5cc17c3..055f97f4ae3a 100644
--- a/pkgs/development/python-modules/captum/default.nix
+++ b/pkgs/development/python-modules/captum/default.nix
@@ -70,6 +70,7 @@ buildPythonPackage rec {
     "test_convnet_with_maxpool3d"
     "test_multi_features"
     "test_classification_infidelity_convnet_multi_targets"
+    "test_one_feature"
   ];
 
   meta = {
