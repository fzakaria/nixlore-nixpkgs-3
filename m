From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.levenshtein: 0.27.6 -> 0.28.0
Date: Thu, 17 Dec 2026 22:36:32 +0000
Message-ID: <603980.patch.fdcede572459@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/fdcede57245990b4e2fe87db671a00592f179780
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223632.Kha9JRgvPm3UzS3I9hfFEC2KeLzYZKzA8AbK4DZHF0g@z>

Diff: https://github.com/rapidfuzz/Levenshtein/compare/v0.27.6...v0.28.0

Changelog: https://github.com/rapidfuzz/Levenshtein/blob/v0.28.0/HISTORY.md
---
 pkgs/development/python-modules/levenshtein/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index c4cab75ef64c..a31956c89e13 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   cmake,
-  cython_3_2,
+  cython,
   ninja,
   scikit-build-core,
   rapidfuzz-cpp,
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAtts: {
   pname = "levenshtein";
-  version = "0.27.6";
+  version = "0.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "Levenshtein";
     tag = "v${finalAtts.version}";
-    hash = "sha256-2bfoIs0ar3yzZ+m6uSRq0jg4VsOd+hxXuRARNO2/jTg=";
+    hash = "sha256-/L5jWrP77AwsuzdVBZIIebqTZt1VPkvUrMmQrDe8ZYU=";
   };
 
   build-system = [
     cmake
-    cython_3_2
+    cython
     ninja
     scikit-build-core
   ];
