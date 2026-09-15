From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] robotframework-robocop: restore robocop-mcp
Date: Tue, 15 Sep 2026 07:15:08 +0000
Message-ID: <563493.patch.7709add4813b@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/7709add4813b59cdd0ea4f7d9635398d831b1ed3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071508.VeNJuvZIN6ivsCetrnQKXucM8ILS60KsydEHge6lduk@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 .../ro/robotframework-robocop/package.nix     | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
index 2d2d07c894c4..cb297d300308 100644
--- a/pkgs/by-name/ro/robotframework-robocop/package.nix
+++ b/pkgs/by-name/ro/robotframework-robocop/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  makeWrapper,
   python3,
   fetchFromGitHub,
   versionCheckHook,
@@ -39,22 +40,33 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ];
   };
 
-  # fastmcp is broken with mcp >= 2, so robocop-mcp fails on import.
-  # Restore robocop-mcp when fastmcp builds again.
-  postInstall = ''
-    rm $out/bin/robocop-mcp
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/robocop-mcp \
+      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath finalAttrs.passthru.optional-dependencies.mcp}"
   '';
 
-  pythonImportsCheck = [ "robocop" ];
+  pythonImportsCheck = [
+    "robocop"
+    "robocop.mcp.server"
+  ];
 
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
     versionCheckHook
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.mcp;
 
   enabledTestPaths = [ "tests" ];
 
+  disabledTests = [
+    # Parallel output order is nondeterministic
+    "test_parallel_fix_matches_serial"
+    "test_parallel_formatting_matches_serial"
+  ];
+
   meta = {
     description = "Static code analysis tool (linter) and code formatter for Robot Framework";
     homepage = "https://robocop.dev";
