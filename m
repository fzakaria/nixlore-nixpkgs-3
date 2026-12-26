From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anthropic: fix Darwin tests
Date: Sat, 26 Dec 2026 22:11:31 +0000
Message-ID: <607791.patch.65353f536dcc@nixpkgs.nixlore.dev>
In-Reply-To: <607791@nixpkgs.nixlore.dev>
References: <607791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607791/commits/65353f536dcc20bd36f30cbe92bf6387512d069d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow local networking for tests that start loopback servers in the
Darwin sandbox. Also disable the aiohttp refused-connection test on
Darwin because connecting to a bound but non-listening loopback port
times out instead of failing fast with ECONNREFUSED.

Assisted-by: Devin SWE2.1
---
 pkgs/development/python-modules/anthropic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 3131abcb5543..d14808453477 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -129,6 +129,10 @@ buildPythonPackage (finalAttrs: {
     #     Actual message: "path '/nix/var/nix/builds/nix-53257-3010075771/pytest-of-_nixbld1/pytest-0/popen-gw2/test_resolve_path_symlink_out_0/mount/leak': permission denied"
     "test_resolve_path_absolute_inside_workdir"
     "test_resolve_path_symlink_out_of_allowed_root_is_rejected"
+
+    # On Darwin, connecting to a socket that is bound but not listening times
+    # out instead of failing fast with ECONNREFUSED.
+    "test_aiohttp_refused_connection_is_not_a_timeout"
   ];
 
   disabledTestPaths = [
@@ -141,6 +145,8 @@ buildPythonPackage (finalAttrs: {
     "-Wignore::DeprecationWarning"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Anthropic's safety-first language model APIs";
     homepage = "https://github.com/anthropics/anthropic-sdk-python";
