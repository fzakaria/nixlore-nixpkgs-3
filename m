From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-remotes: 1.3.0 -> 1.4.0
Date: Sat, 21 Nov 2026 20:53:08 +0000
Message-ID: <591462.patch.9f2bfa7ec76d@nixpkgs.nixlore.dev>
In-Reply-To: <591462@nixpkgs.nixlore.dev>
References: <591462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591462/commits/9f2bfa7ec76df488b467b23ab07353632a71d991
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 .../python-modules/aiohttp-remotes/default.nix           | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
index 85dcc32792e1..0d315fc7a405 100644
--- a/pkgs/development/python-modules/aiohttp-remotes/default.nix
+++ b/pkgs/development/python-modules/aiohttp-remotes/default.nix
@@ -7,19 +7,18 @@
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "aiohttp-remotes";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp-remotes";
     tag = "v${version}";
-    hash = "sha256-/bcYrpZfO/sXc0Tcpr67GBqCu4ZSAVmUj9kzupIHHnM=";
+    hash = "sha256-eFDUc18zGGLkc5Ip87r+UAX6+yzbFGhHo9g8m20hFk0=";
   };
 
   build-system = [
@@ -28,7 +27,6 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
-    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -37,6 +35,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # pytest-asyncio warns about the unset loop scope, upstream turns warnings into errors
+  pytestFlags = [ "-oasyncio_default_fixture_loop_scope=function" ];
+
   pythonImportsCheck = [ "aiohttp_remotes" ];
 
   __darwinAllowLocalNetworking = true;
