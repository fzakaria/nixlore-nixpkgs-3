From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] python3Packages.aioamazondevices: 18.1.2 -> 18.3.1
Date: Sat, 19 Dec 2026 22:23:35 +0000
Message-ID: <604828.patch.69d35b81f096@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/69d35b81f0964e7f19a0edac2fcbd11d53085bce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222335.xecxlCVlX_BqQpphUxHa5CKC3qv_3PDbW6fEY02FvZs@z>

Diff: https://github.com/chemelli74/aioamazondevices/compare/v18.1.2...v18.3.1

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v18.3.1/CHANGELOG.md
---
 .../python-modules/aioamazondevices/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index c1d212544087..4520402dcf31 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -7,7 +7,7 @@
   httpx,
   langcodes,
   lib,
-  orjson,
+  meteorjson,
   poetry-core,
   pytest-cov-stub,
   pytestCheckHook,
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioamazondevices";
-  version = "18.1.2";
+  version = "18.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P8YZFInfnz6UMH+o3/E7qX9AQPNVQDAL4jyWezXrsDg=";
+    hash = "sha256-U/OGo9j8Y6G6RxaUlyzQ/nJviPydGzblhg7siOumfUY=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
     httpx
     langcodes
-    orjson
+    meteorjson
     python-dateutil
   ]
   ++ httpx.optional-dependencies.http2;
