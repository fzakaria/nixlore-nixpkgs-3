From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-ai-harness: 2.54.0 -> 2.79.0
Date: Sun, 27 Dec 2026 22:26:07 +0000
Message-ID: <608246.patch.a9f08100fca2@nixpkgs.nixlore.dev>
In-Reply-To: <608246@nixpkgs.nixlore.dev>
References: <608246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608246/commits/a9f08100fca2aaf30e4d78b60c099c3353d7a33c
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-ai-harness/default.nix     | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-harness/default.nix b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
index e91dda0cf143..2e2bc8e10155 100644
--- a/pkgs/development/python-modules/pydantic-ai-harness/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
@@ -9,8 +9,7 @@
 
   # dependencies
   genai-prices,
-  httpx,
-  json-repair,
+  httpx2,
   pydantic-ai-slim,
 }:
 
@@ -19,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-ai-harness";
-  version = "2.54.0";
+  version = "2.79.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fkE2rww4xoJgeGCF/MP4ijZySTcU411NriIVa7w6NXs=";
+    hash = "sha256-9jT5u578KtoSGH86VR41V4AYjPrcFUDmeBsTs+5H8qA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/pydantic_ai_harness";
@@ -38,8 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     genai-prices
-    httpx
-    json-repair
+    httpx2
     pydantic-ai-slim
   ];
 
