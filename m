From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] python3Packages.rokuecp: fix test execution
Date: Wed, 30 Sep 2026 16:36:43 +0000
Message-ID: <568727.patch.97eb33546a48@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/97eb33546a4807dff5b74d12bbd61ae239d8fc01
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rokuecp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rokuecp/default.nix b/pkgs/development/python-modules/rokuecp/default.nix
index 811e834918ab..f67e0c0a8ba0 100644
--- a/pkgs/development/python-modules/rokuecp/default.nix
+++ b/pkgs/development/python-modules/rokuecp/default.nix
@@ -11,7 +11,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezegun,
-  pytestCheckHook,
+  pytest8_3CheckHook,
   xmltodict,
   yarl,
 }:
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-freezegun
-    pytestCheckHook
+    pytest8_3CheckHook
   ];
 
   disabledTests = [
