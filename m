From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.29.8 -> 2.30.0
Date: Wed, 23 Dec 2026 23:14:25 +0000
Message-ID: <606690.patch.605fcbafe9b7@nixpkgs.nixlore.dev>
In-Reply-To: <606690@nixpkgs.nixlore.dev>
References: <606690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606690/commits/605fcbafe9b73ade8fe818dc8c4ddf47bb1733ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdm-project/pdm/compare/2.29.8...2.30.0

Changelog: https://github.com/pdm-project/pdm/releases/tag/2.30.0
---
 pkgs/by-name/pd/pdm/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 8d7add3396cd..44fcf78ebe58 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdm";
-  version = "2.29.8";
+  version = "2.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm";
     tag = version;
-    hash = "sha256-7ys3IJxi8KtbqL1m3X36UvREna0cudVoc4xTZzdchts=";
+    hash = "sha256-MsR6nLWGmqCmCSBjBvj1I4pYUIZVjMfynAVzk6Jb0AE=";
   };
 
   postPatch = ''
@@ -37,6 +37,7 @@ python3Packages.buildPythonApplication rec {
     [
       argcomplete
       blinker
+      certifi
       dep-logic
       filelock
       findpython
@@ -97,6 +98,7 @@ python3Packages.buildPythonApplication rec {
 
   preCheck = ''
     export HOME=$TMPDIR
+    unset SSL_CERT_FILE
     substituteInPlace tests/cli/test_run.py \
       --replace-fail "/bin/bash" "${runtimeShell}"
   '';
