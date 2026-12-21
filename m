From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.python-multipart: 0.0.34 -> 0.0.36
Date: Mon, 21 Dec 2026 06:13:40 +0000
Message-ID: <605356.patch.da01028c6844@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/da01028c68440fa4c2b4f182fc5ac64528a5fe04
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kludex/python-multipart/compare/0.0.34...0.0.36

Changelog: https://github.com/Kludex/python-multipart/blob/0.0.36/CHANGELOG.md
---
 .../python-modules/python-multipart/default.nix        | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index b8a5f5ce422e..b3658291ba78 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   pytestCheckHook,
   pyyaml,
+  uv-dynamic-versioning,
 
   # for passthru.tests
   asgi-csrf,
@@ -16,17 +17,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-multipart";
-  version = "0.0.34";
+  version = "0.0.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "python-multipart";
     tag = finalAttrs.version;
-    hash = "sha256-yZgoUykuPrqEqjnbzbLBoIxk1DXVsK3osyEjnvIoato=";
+    hash = "sha256-lMaecjnvVHa4fNgaHfAxHvisKIrxr6tvCJfS7QYq6sg=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
 
   pythonImportsCheck = [ "python_multipart" ];
 
