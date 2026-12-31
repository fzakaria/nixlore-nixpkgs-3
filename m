From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/74] python3Packages.cross-web: 0.7.0 -> 0.9.0
Date: Thu, 31 Dec 2026 04:01:04 +0000
Message-ID: <609704.patch.8b79fc1499cf@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/8b79fc1499cfe5669b2cff1392431433fd40af71
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usecross/cross-web/compare/0.7.0...0.9.0

Changelog: https://github.com/usecross/cross-web/blob/0.9.0/CHANGELOG.md
---
 .../python-modules/cross-web/default.nix            | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
index f31f44c211a0..84f08f673591 100644
--- a/pkgs/development/python-modules/cross-web/default.nix
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -10,7 +10,6 @@
   hatchling,
   httpx,
   litestar,
-  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-django,
   pytest9_1CheckHook,
@@ -26,20 +25,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cross-web";
-  version = "0.7.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usecross";
     repo = "cross-web";
-    rev = finalAttrs.version;
-    hash = "sha256-JxwzTU17jCQMFNCtmcZVAZQnwDZjHNxCGNdKhkCMoPs=";
+    tag = finalAttrs.version;
+    hash = "sha256-zINaeqiFHOqWpUA1saQnmF/rkxNGPexDq6i19OnRKmc=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [ typing-extensions ];
@@ -87,7 +82,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Universal web framework adapter for Python";
     homepage = "https://github.com/usecross/cross-web";
-    changelog = "https://github.com/usecross/cross-web/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/usecross/cross-web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
