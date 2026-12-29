From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.datalad: enable shell completion tests
Date: Tue, 29 Dec 2026 19:50:33 +0000
Message-ID: <609080.patch.e0a40ceadc03@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/e0a40ceadc03bf66d766ec8f7646a367ef904cf0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index e7ab0991588c..94b7a77dcff3 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -71,7 +71,8 @@ buildPythonPackage (finalAttrs: {
   dependencies =
     finalAttrs.passthru.optional-dependencies.core
     ++ finalAttrs.passthru.optional-dependencies.downloaders
-    ++ finalAttrs.passthru.optional-dependencies.publish;
+    ++ finalAttrs.passthru.optional-dependencies.publish
+    ++ finalAttrs.passthru.optional-dependencies.misc;
 
   optional-dependencies = {
     # order matches upstream pyproject.toml
@@ -134,6 +135,13 @@ buildPythonPackage (finalAttrs: {
     # Tries to spawn a subshell and fails
     "test_shell_completion_source"
 
+    # Sensitive to the exact bash and argcomplete versions:
+    # expects the completion format of a newer argcomplete than packaged
+    "test_shell_completion_function"
+
+    # Directory completion returns nothing in the sandbox
+    "test_completion"
+
     # Times out
     "test_rerun_unrelated_nonrun_left_run_right"
 
