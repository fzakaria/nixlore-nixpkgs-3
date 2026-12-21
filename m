From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] python3Packages.karton-core: 6.1.1 -> 6.1.2
Date: Mon, 21 Dec 2026 09:32:43 +0000
Message-ID: <605404.patch.a91727e528c8@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/a91727e528c8d8c4cae859c3147070b4c9d20470
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CERT-Polska/karton/releases/tag/v6.1.2
---
 pkgs/development/python-modules/karton-core/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
index f22a86a02345..d77968acc9d5 100644
--- a/pkgs/development/python-modules/karton-core/default.nix
+++ b/pkgs/development/python-modules/karton-core/default.nix
@@ -7,6 +7,7 @@
   fastapi,
   fetchFromGitHub,
   httpx2,
+  msgspec,
   orjson,
   pydantic,
   pyjwt,
@@ -18,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "karton-core";
-  version = "6.1.1";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/IV7G6Lim7h9rFr073g7SBGbK/tCA0MNaVfYC+a6S98=";
+    hash = "sha256-misk1DzsyOCFi4So+eV2JIieaja2K0F4cSbiIFLTSII=";
   };
 
   build-system = [ setuptools ];
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
     cryptography
     fastapi
     httpx2
+    msgspec
     orjson
     pydantic
     pyjwt
