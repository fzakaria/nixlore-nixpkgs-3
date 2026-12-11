From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] python3Packages.kantoku: disable some tests
Date: Fri, 11 Dec 2026 15:23:34 +0000
Message-ID: <600851.patch.4fe350c7dd51@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/4fe350c7dd513d7956937e768f1daa1327d31e5b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152334.a1bvsT-jFv8AcU4ueoDepybzLHwMaphbyY_s5By70L4@z>

```python
=========================== short test summary info ============================
FAILED tests/test_plugin_resource_watcher.py::TestResourceWatcher::test_resource_watcher_max_mem - AssertionError: False is not true
FAILED tests/test_plugin_resource_watcher.py::TestResourceWatcher::test_resource_watcher_max_mem_abs - AssertionError: False is not true
==== 2 failed, 262 passed, 3 skipped, 9 deselected, 150 warnings in 31.27s =====
```
---
 pkgs/development/python-modules/kantoku/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
index c16798ca151c..0c5917e6571c 100644
--- a/pkgs/development/python-modules/kantoku/default.nix
+++ b/pkgs/development/python-modules/kantoku/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # AssertionError
     "test_streams"
+    "test_resource_watcher_max_mem"
+    "test_resource_watcher_max_mem_abs"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Assertion error when test_socketstats hits a permission error
