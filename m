From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/73] python3Packages.pyseventeentrack: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:40 +0000
Message-ID: <608646.patch.21b6b1cf3640@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/21b6b1cf36409477e863acb0bf47336454667f77
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyseventeentrack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyseventeentrack/default.nix b/pkgs/development/python-modules/pyseventeentrack/default.nix
index 4a98e6637ac5..8a1ba31789dd 100644
--- a/pkgs/development/python-modules/pyseventeentrack/default.nix
+++ b/pkgs/development/python-modules/pyseventeentrack/default.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   lib,
   poetry-core,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytz,
 }:
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aresponses
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   meta = {
