From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyforeca: remove disabled
Date: Mon, 21 Dec 2026 01:34:03 +0000
Message-ID: <605304.patch.9f016437af93@nixpkgs.nixlore.dev>
In-Reply-To: <605304@nixpkgs.nixlore.dev>
References: <605304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605304/commits/9f016437af938af0672766ead2f43fe8ee350e74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyforeca/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyforeca/default.nix b/pkgs/development/python-modules/pyforeca/default.nix
index 02e92baafae7..d412710f223c 100644
--- a/pkgs/development/python-modules/pyforeca/default.nix
+++ b/pkgs/development/python-modules/pyforeca/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  pythonOlder,
   pytest-asyncio,
   pytestCheckHook,
 }:
@@ -14,8 +13,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "foreca-dev";
     repo = "pyforeca";
