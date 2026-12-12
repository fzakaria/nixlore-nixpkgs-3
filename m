From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.mcp_1: 1.29.0 -> 1.30.0, pin pytest 9.1
Date: Sat, 12 Dec 2026 15:19:51 +0000
Message-ID: <601400.patch.20240334386d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/20240334386d0c74068e04d14917afc27215fe4a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151951.TBAyhs8PUO4yr1KZ-cQmDl6u-nOe8d8ydTR2OGzuJOU@z>

Tests don't even start with latest pytest, 1.29.0 is also broken with latest pydantic.
---
 pkgs/development/python-modules/mcp/1.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/1.nix b/pkgs/development/python-modules/mcp/1.nix
index a168b6cc90c4..ff9ada26dd67 100644
--- a/pkgs/development/python-modules/mcp/1.nix
+++ b/pkgs/development/python-modules/mcp/1.nix
@@ -36,20 +36,20 @@
   pytest-asyncio,
   pytest-examples,
   pytest-xdist,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "mcp";
-  version = "1.29.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lRlj5RT/R5zrYL5XpdQR2l9t99G94WTsubN0gSQekMc=";
+    hash = "sha256-EkmTqsK+vBJcURuwFkhtNJMFgtzgw/7Cd+Fpav4P/ko=";
   };
 
   # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
@@ -103,7 +103,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-examples
     pytest-xdist
-    pytestCheckHook
+    pytest9_1CheckHook
     requests
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
