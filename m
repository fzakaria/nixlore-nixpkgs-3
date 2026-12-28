From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/63] python3Packages.pyseventeentrack: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:41 +0000
Message-ID: <608646.patch.f1330a60a152@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/f1330a60a1527e98b8552739b28479fd9e8f4075
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201541.iu99l3iZwlby4dSOuLEsupPyKJ8aIki5O-D6VKo0L8c@z>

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
