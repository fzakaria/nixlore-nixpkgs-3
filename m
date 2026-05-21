From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cross-web: 0.7.0 -> 0.9.0
Date: Thu, 21 May 2026 00:43:54 +0000
Message-ID: <522435.patch.18dfc67b97ca@nixpkgs.nixlore.dev>
In-Reply-To: <522435@nixpkgs.nixlore.dev>
References: <522435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522435/commits/18dfc67b97ca9f1d4413c331e7d1343c7acfe116
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usecross/cross-web/compare/0.7.0...0.9.0

Changelog: https://github.com/usecross/cross-web/blob/0.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/cross-web/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
index 827ce4c250ff..b5033ab03832 100644
--- a/pkgs/development/python-modules/cross-web/default.nix
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -25,14 +25,14 @@
 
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
 
   build-system = [ hatchling ];
@@ -76,7 +76,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Universal web framework adapter for Python";
     homepage = "https://github.com/usecross/cross-web";
-    changelog = "https://github.com/usecross/cross-web/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/usecross/cross-web/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
