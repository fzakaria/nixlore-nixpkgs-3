From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iaqualink: 0.7.0 -> 0.8.0
Date: Mon, 30 Nov 2026 17:59:30 +0000
Message-ID: <595690.patch.abd440843478@nixpkgs.nixlore.dev>
In-Reply-To: <595690@nixpkgs.nixlore.dev>
References: <595690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595690/commits/abd440843478562fba3e124f1bb0b45b1e8c91d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130175930.QHoY81J05Ks1Tojgyg9-9tm1yh5D3nIKRjXgkWizxpQ@z>

Changelog: https://github.com/flz/iaqualink-py/releases/tag/v0.8.0
---
 pkgs/development/python-modules/iaqualink/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iaqualink/default.nix b/pkgs/development/python-modules/iaqualink/default.nix
index 4a387e15993f..c3ecc789b50f 100644
--- a/pkgs/development/python-modules/iaqualink/default.nix
+++ b/pkgs/development/python-modules/iaqualink/default.nix
@@ -5,24 +5,27 @@
   hatch-vcs,
   hatchling,
   httpx-retries,
+  httpx-ws,
   httpx,
+  pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   pyyaml,
   respx,
+  syrupy,
   typer,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "iaqualink";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flz";
     repo = "iaqualink-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bn4dcfTRkY+qc/c39ip+vZvlbqll7qZOl7phMgw9EjY=";
+    hash = "sha256-zpKZd6t5z7xLAZkXdedIWiRKzg2P5KLnXUXTtTXjkbc=";
   };
 
   build-system = [
@@ -33,6 +36,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     httpx
     httpx-retries
+    httpx-ws
   ]
   ++ httpx.optional-dependencies.http2;
 
@@ -44,9 +48,11 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
     respx
+    syrupy
     typer
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
