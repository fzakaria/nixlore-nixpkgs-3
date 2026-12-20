From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elevenlabs: 2.82.0 -> 2.85.0
Date: Sun, 20 Dec 2026 02:07:19 +0000
Message-ID: <604907.patch.2729691989a1@nixpkgs.nixlore.dev>
In-Reply-To: <604907@nixpkgs.nixlore.dev>
References: <604907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604907/commits/2729691989a191fed6d40606977e797ffd67f4e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elevenlabs/elevenlabs-python/compare/v2.82.0...v2.85.0

Changelog: https://github.com/elevenlabs/elevenlabs-python/releases/tag/v2.85.0
---
 pkgs/development/python-modules/elevenlabs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 01ada921b2af..d5c223b66944 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
   httpx,
   lib,
@@ -14,19 +15,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elevenlabs";
-  version = "2.82.0";
+  version = "2.85.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N9AImCGnfg0QUd4Uo4Ptl/VdeaJW2ngR3WeAo5Wfcd8=";
+    hash = "sha256-QUaxkkEeYcgDE75EzGpR56LHI7R2ZRo1nhbedxswUvA=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
+    cryptography
     httpx
     pydantic
     pydantic-core
