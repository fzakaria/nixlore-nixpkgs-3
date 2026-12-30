From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disnake: fix build with pytest-asyncio 1.4
Date: Wed, 30 Dec 2026 01:03:10 +0000
Message-ID: <609229.patch.831958e4fc40@nixpkgs.nixlore.dev>
In-Reply-To: <609229@nixpkgs.nixlore.dev>
References: <609229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609229/commits/831958e4fc406fe72d2c5f6e883a462a0c522474
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit d874fa00a148f01aa6664284bb6586eeedd98ef9)
---
 pkgs/development/python-modules/disnake/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
index 21deeddc5e7f..4d1492eedd95 100644
--- a/pkgs/development/python-modules/disnake/default.nix
+++ b/pkgs/development/python-modules/disnake/default.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   pytest-asyncio,
   looptime,
+  pythonOlder,
   withVoice ? true,
   ffmpeg,
 }:
@@ -54,8 +55,13 @@ buildPythonPackage rec {
   pytestFlags = [
     # DeprecationWarning: There is no current event loop
     "-Wignore::DeprecationWarning"
+    # disnake.Client() in sync test fixtures leaks an event loop
+    "-Wignore:unclosed event loop:ResourceWarning"
   ];
 
+  # RuntimeError: There is no current event loop, since pytest-asyncio 1.4
+  disabledTestPaths = lib.optionals (pythonOlder "3.14") [ "tests/test_events.py" ];
+
   pythonImportsCheck = [
     "disnake"
     "disnake.file"
