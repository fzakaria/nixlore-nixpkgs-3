From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.rokuecp: fix test execution
Date: Wed, 30 Sep 2026 16:36:42 +0000
Message-ID: <568727.patch.5ec15935dc21@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/5ec15935dc21d29557057df3befc140c006817bf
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
