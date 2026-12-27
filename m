From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiorpcx: fix build
Date: Sun, 27 Dec 2026 14:15:39 +0000
Message-ID: <608067.patch.cca7ae6d79fe@nixpkgs.nixlore.dev>
In-Reply-To: <608067@nixpkgs.nixlore.dev>
References: <608067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608067/commits/cca7ae6d79fe40e828e795d09b4aeeecddf99111
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/aiorpcx/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index 50bb05f7ac11..85b4e21b45fc 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   setuptools,
   websockets,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
@@ -22,11 +22,10 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # fix asyncio.get_event_loop() usage in tests for python 3.14
+    # Remove event_loop fixture usage from tests
     (fetchpatch2 {
       url = "https://github.com/kyuupichan/aiorpcX/commit/b8ce32889c45c98b44c4e247ec0b0ae206e9ee91.patch?full_index=1";
-      hash = "sha256-EIxGR3M5dfX4ZyPFftVdPFcsg9WwYBG/h31edu6Te8o=";
-      includes = [ "tests/test_util.py" ];
+      hash = "sha256-t4+X9OqEQAzCAyfJk4LBAMCLxBEDQfv5TnB/66LTOxU=";
     })
     # make test_misc async so it runs inside pytest-asyncio's loop on python 3.14
     (fetchpatch2 {
@@ -40,7 +39,7 @@ buildPythonPackage rec {
   optional-dependencies.ws = [ websockets ];
 
   nativeCheckInputs = [
-    pytest-asyncio_0
+    pytest-asyncio
     pytestCheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
