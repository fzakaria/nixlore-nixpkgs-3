From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.py-key-value-aio: 0.4.5 -> 0.4.6
Date: Tue, 15 Sep 2026 07:14:56 +0000
Message-ID: <563493.patch.b2d74c75e724@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/b2d74c75e7240d96960a386112e13acc0ff852f1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071456.8mAND35o0UEH5jmlTrWSo3qXotYdJnX01fbGc7DwLa8@z>

Diff: https://github.com/strawgate/py-key-value/compare/0.4.5...0.4.6
Changelog: https://github.com/strawgate/py-key-value/releases/tag/0.4.6
Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/py-key-value-aio/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
index 01ff2d2fd7ef..11904108e4d7 100644
--- a/pkgs/development/python-modules/py-key-value-aio/default.nix
+++ b/pkgs/development/python-modules/py-key-value-aio/default.nix
@@ -54,19 +54,21 @@
   dirty-equals,
   inline-snapshot,
   pytest-asyncio,
+  pytest-dotenv,
+  pytest-timeout,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "py-key-value-aio";
-  version = "0.4.5";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawgate";
     repo = "py-key-value";
     tag = finalAttrs.version;
-    hash = "sha256-N+bqgKkSVGEKW/BEWgcFiHEuFjGbgIn/j33Vd0YoJ7s=";
+    hash = "sha256-R++5cuFjr5HYZhzzYwE4PZNI2ZUmzZ8JHzSfJNqLQk4=";
   };
 
   # Tests fail when using pytest-xdist ('Worker crashes')
@@ -154,9 +156,12 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "key_value.aio" ];
 
   nativeCheckInputs = [
+    cryptography
     dirty-equals
     inline-snapshot
     pytest-asyncio
+    pytest-dotenv
+    pytest-timeout
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.filetree
