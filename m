From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/63] python3Packages.pylaunches: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:22 +0000
Message-ID: <608646.patch.f24f451f5a97@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/f24f451f5a97a7bb969fa8cd834f87cf399212da
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201522.yKoGFrTOY457SZ046mJyv3WIFSUPOIxYaDsc8DM7-_M@z>

---
 pkgs/development/python-modules/pylaunches/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylaunches/default.nix b/pkgs/development/python-modules/pylaunches/default.nix
index 96d739a9a48a..3fb40ce860f3 100644
--- a/pkgs/development/python-modules/pylaunches/default.nix
+++ b/pkgs/development/python-modules/pylaunches/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-asyncio,
 }:
 
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aresponses
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-asyncio
   ];
 
