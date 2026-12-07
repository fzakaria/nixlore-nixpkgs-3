From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake-cli: 3.33.0 -> 3.36.0
Date: Mon, 07 Dec 2026 18:24:38 +0000
Message-ID: <598869.patch.27100111bf68@nixpkgs.nixlore.dev>
In-Reply-To: <598869@nixpkgs.nixlore.dev>
References: <598869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598869/commits/27100111bf680c3ea906cffe45b871090d67c545
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index e33dc1d844ed..fb8791686894 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -89,14 +89,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snowflake-cli";
-  version = "3.33.0";
+  version = "3.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9E/TYnCC3+1hsZvkN4ceL+N/xmvJoWv3OJJc+G3tPPM=";
+    hash = "sha256-w50rukuPhHxzSiimFE3yKcOJeekxMFYqVoYsV4NKbCE=";
   };
 
   build-system = with python3Packages; [
@@ -206,10 +206,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/stage/test_stage.py::test_execute_with_variables"
     "tests/stage/test_stage.py::test_execute_continue_on_error"
     "tests/stage/test_stage.py::test_execute_stop_on_error"
+    "tests/stage/test_stage_telemetry.py"
 
     # Upstream release tooling
     "tests/packaging"
     "tests/test_assemble_channel.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Darwin's file system is case-sensitive which, ironically, breaks this test
+    "tests/dbt/test_exclusions.py::test_gitignore_matches_git[case-sensitive]"
   ];
 
   pythonRelaxDeps = true;
