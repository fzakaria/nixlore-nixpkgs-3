From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.i3ipc: raise test timeout on darwin
Date: Sat, 21 Nov 2026 05:04:46 +0000
Message-ID: <591159.patch.86a8510d14ff@nixpkgs.nixlore.dev>
In-Reply-To: <591159@nixpkgs.nixlore.dev>
References: <591159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591159/commits/86a8510d14ff3b2a60d1c618f8b96bed54d19043
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 pkgs/development/python-modules/i3ipc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index fab3e9406f7d..902722664fe4 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -65,11 +66,13 @@ buildPythonPackage rec {
     xvfb
   ];
 
+  # Starting Xvfb and i3 for each test can exceed the 5 s timeout from pytest.ini on Darwin
+  pytestFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--timeout=30" ];
+
   disabledTestPaths = [
     # Timeout
     "test/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
     "test/aio/test_shutdown_event.py::TestShutdownEvent::test_shutdown_event_reconnect"
-    "test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions"
     # Flaky
     "test/test_window.py::TestWindow::test_detailed_window_event"
     "test/aio/test_workspace.py::TestWorkspace::test_workspace"
