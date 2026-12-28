From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/66] python3Packages.pybalboa: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:09 +0000
Message-ID: <608646.patch.5cf2efbf9bf2@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/5cf2efbf9bf26ac1361af8d80c5e29e958a70d48
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201509.A-6LVqmF3kB4rPJNce9F7RD8C4WoD8CyhwP8CUc710k@z>

---
 pkgs/development/python-modules/pybalboa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybalboa/default.nix b/pkgs/development/python-modules/pybalboa/default.nix
index 92e63b6d61fc..02aa23396b71 100644
--- a/pkgs/development/python-modules/pybalboa/default.nix
+++ b/pkgs/development/python-modules/pybalboa/default.nix
@@ -5,7 +5,7 @@
   poetry-core,
   poetry-dynamic-versioning,
   pytest-asyncio_0,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTests = [
