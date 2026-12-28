From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] oelint-adv: fix tests with pytest 9.2
Date: Mon, 28 Dec 2026 10:59:55 +0000
Message-ID: <608416.patch.6a2627b3ad3f@nixpkgs.nixlore.dev>
In-Reply-To: <608416@nixpkgs.nixlore.dev>
References: <608416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608416/commits/6a2627b3ad3fe517cdbb7f19f5377458103b642c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-forked 1.7.5 does not work with pytest 9.2: every forked test
exits with status 3, because the test report now has a NodeId that
marshal cannot serialize. Apply the open upstream fix to the
pytest-forked used for the tests.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 9fdc4851a448802f1b11a1ea4f76d864a3b7bd53)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index 310a55e4e910..83de10ce8b28 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -3,6 +3,7 @@
   nix-update-script,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -40,7 +41,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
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
     pytest-xdist
     pytestCheckHook
   ];
