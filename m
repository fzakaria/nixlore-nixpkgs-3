From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/74] python3Packages.skoda-public-api: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:46 +0000
Message-ID: <608646.patch.ec691bf2c2ad@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/ec691bf2c2ade364394881e7598640201be2266c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201546.ncFcqrYUR_L_LGKMq7Qz-3ySEjDkJ7XBEscOD8E3NSw@z>

---
 pkgs/development/python-modules/skoda-public-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skoda-public-api/default.nix b/pkgs/development/python-modules/skoda-public-api/default.nix
index f4764c343653..13aff80e8e00 100644
--- a/pkgs/development/python-modules/skoda-public-api/default.nix
+++ b/pkgs/development/python-modules/skoda-public-api/default.nix
@@ -9,7 +9,7 @@
   pydantic,
   pygments,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pyyaml,
   setuptools,
 }:
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   # These tests call the live Škoda test API.
