From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.oelint-parser: fix tests with pytest 9.2
Date: Mon, 28 Dec 2026 10:59:53 +0000
Message-ID: <608416.patch.35096db23636@nixpkgs.nixlore.dev>
In-Reply-To: <608416@nixpkgs.nixlore.dev>
References: <608416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608416/commits/35096db2363689fb01ffe7bec89f88021e815ab8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-forked 1.7.5 does not work with pytest 9.2: every forked test
exits with status 3, because the test report now has a NodeId that
marshal cannot serialize. Apply the open upstream fix to the
pytest-forked used for the tests.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 2a516e8de4ac06adc39d0960261e7195d5bcd1d7)
---
 .../python-modules/oelint-parser/default.nix          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index b2b862150d2c..c9ab9b6e9a77 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   setuptools,
   deprecated,
@@ -37,7 +38,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-cov-stub
-    pytest-forked
+    (pytest-forked.overridePythonAttrs (old: {
+      patches = old.patches or [ ] ++ [
+        # https://github.com/pytest-dev/pytest-forked/pull/112
+        (fetchpatch {
+          url = "https://github.com/pytest-dev/pytest-forked/commit/011c39af6f9adc26ef2881d97b2df7bc77f3ab7d.patch";
+          hash = "sha256-gqGctTRRjLfivVpU4jJ4TessvHAXb6Mw58TeFLe+y24=";
+        })
+      ];
+    }))
     pytest-random-order
     pytestCheckHook
   ];
