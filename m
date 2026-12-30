From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyipp: fix build
Date: Wed, 30 Dec 2026 19:41:05 +0000
Message-ID: <609546.patch.a21b7f647a9f@nixpkgs.nixlore.dev>
In-Reply-To: <609546@nixpkgs.nixlore.dev>
References: <609546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609546/commits/a21b7f647a9fbf7cd6424c93300217532e5e74eb
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyipp/default.nix b/pkgs/development/python-modules/pyipp/default.nix
index 47ddb9033b3f..5d86c33cbcf1 100644
--- a/pkgs/development/python-modules/pyipp/default.nix
+++ b/pkgs/development/python-modules/pyipp/default.nix
@@ -8,9 +8,9 @@
   deepmerge,
   fetchFromGitHub,
   poetry-core,
-  pytest-asyncio,
+  pytest-asyncio_0,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   yarl,
 }:
@@ -44,9 +44,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aresponses
-    pytest-asyncio
+    pytest-asyncio_0
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
