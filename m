From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lxml: 6.1.3 -> 6.2.1
Date: Thu, 31 Dec 2026 16:49:45 +0000
Message-ID: <609898.patch.85d9716f61ec@nixpkgs.nixlore.dev>
In-Reply-To: <609898@nixpkgs.nixlore.dev>
References: <609898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609898/commits/85d9716f61ec86e2d9089f860e800ef7f47d68b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxml/lxml/compare/lxml-6.1.3-1...lxml-6.2.1

Changelog: https://github.com/lxml/lxml/blob/lxml-6.2.1/CHANGES.txt
(cherry picked from commit 56736cfb36c032498a68000c8db8610e6e309f17)
---
 pkgs/development/python-modules/lxml/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index 43ebff6e4e3f..46a1634fd87c 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -18,21 +18,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxml";
-  version = "6.1.3";
+  version = "6.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lxml";
     repo = "lxml";
-    tag = "lxml-${finalAttrs.version}-1";
-    hash = "sha256-n+MBUmoky6VTjU7H6+Gp0mxPeZIwK7uB6/RUOjvq0SU=";
+    tag = "lxml-${finalAttrs.version}";
+    hash = "sha256-WTkqOvfIu9sGw0AfZp43/6K3Ww3ml4GN1SVElFF+WqY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3.2.9,<3.3" "Cython>=3.2.9"
-  '';
-
   build-system = [
     cython
     setuptools
