From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/63] python3Packages.pyaftership: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:40 +0000
Message-ID: <608646.patch.d15eb585abc5@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/d15eb585abc55ce7e3c44fbbed70973e448b6f80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201540.PTKxVPBrzUrQjQmUVmURyMAy0kZl8VRzcwkjPakSxfs@z>

---
 pkgs/development/python-modules/pyaftership/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaftership/default.nix b/pkgs/development/python-modules/pyaftership/default.nix
index 09d8b2d92e08..f45d90fa8724 100644
--- a/pkgs/development/python-modules/pyaftership/default.nix
+++ b/pkgs/development/python-modules/pyaftership/default.nix
@@ -5,7 +5,7 @@
   aiohttp,
   aresponses,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   postPatch = ''
