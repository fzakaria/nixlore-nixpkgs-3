From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.rapidfuzz: 3.14.7 -> 4.0.0
Date: Thu, 17 Dec 2026 22:36:31 +0000
Message-ID: <603980.patch.1623294536da@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/1623294536daab475f76977b18c12906442a29dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223631.aTj3YAXbz42DioI_VmGSem-yeI3ifgzsfBt0VCwQR0Y@z>

Diff: https://github.com/rapidfuzz/RapidFuzz/compare/v3.14.7-1...v4.0.0

Changelog: https://github.com/rapidfuzz/RapidFuzz/blob/v4.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/rapidfuzz/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index ad3f84b4e2fc..bd67a9279cf8 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -6,6 +6,7 @@
   clang-tools,
   cmake,
   cython,
+  hatch-fancy-pypi-readme,
   ninja,
   scikit-build-core,
   numpy,
@@ -18,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rapidfuzz";
-  version = "3.14.7";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "RapidFuzz";
-    tag = "v${finalAttrs.version}-1";
-    hash = "sha256-QBfYHGuWdLisG7tvE/c1Fo+Cz7C+EjfQ2uZTXURtomc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yJPfLS/BlPPEkG1bPLLaInMFd5m4Wc0YuicO4KeV/TM=";
   };
 
   postPatch = ''
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [
     cmake
     cython
+    hatch-fancy-pypi-readme
     ninja
     scikit-build-core
   ]
