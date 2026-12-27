From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiorpcx: fix build
Date: Sun, 27 Dec 2026 14:15:39 +0000
Message-ID: <608067.patch.149046ce2fcb@nixpkgs.nixlore.dev>
In-Reply-To: <608067@nixpkgs.nixlore.dev>
References: <608067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608067/commits/149046ce2fcb64019d6afd6020c01e475f3c21ad
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/aiorpcx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index 50bb05f7ac11..9b8f87f8551f 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -6,7 +6,7 @@
   setuptools,
   websockets,
   pytest-asyncio_0,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
