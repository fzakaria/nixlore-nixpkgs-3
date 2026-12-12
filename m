From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.aioimaplib: use pytest 9.1
Date: Sat, 12 Dec 2026 15:20:16 +0000
Message-ID: <601400.patch.9a55873abb5e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9a55873abb5ef8f1a554a9a4218e8a78f4bc8a5c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152016.no4yvNfICC0ohFDB4TxvYThBUV6LzUAyvUX0KVyCQyk@z>

Otherwise the tests fail with

    AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'. Did you mean: '_arg2node2fixturedefs'?

due to the old pytest-asyncio version.
---
 pkgs/development/python-modules/aioimaplib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index cb5774ea2c3a..dc86e4daa6e0 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -8,7 +8,7 @@
   poetry-core,
   pyopenssl,
   pytest-asyncio_0,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytz,
 }:
 
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     mock
     pyopenssl
     pytest-asyncio_0
-    pytestCheckHook
+    pytest9_1CheckHook
     pytz
   ];
 
