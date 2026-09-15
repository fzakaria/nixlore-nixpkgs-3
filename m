From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] mcp-nixos: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:02 +0000
Message-ID: <563493.patch.870e66ef07c1@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/870e66ef07c1d2639569695576e327da3bfc789f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071502.XYBr975m7JhSUqxwPoOeSiV7UnuDJsqL-tsR0jJVsU0@z>

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/mc/mcp-nixos/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index 5156ac9f2b7d..549120f4b58f 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -3,14 +3,6 @@
   fetchFromGitHub,
   python3Packages,
 }:
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
-    }
-  );
-in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-nixos";
   version = "3.0.2";
@@ -23,15 +15,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-dugBcQqUWItvuO3VYFANm/istcVwGilwzZ33cfaSW3g=";
   };
 
-  build-system = [ pythonPackages.hatchling ];
+  build-system = [ python3Packages.hatchling ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     beautifulsoup4
     fastmcp
     requests
   ];
 
-  nativeCheckInputs = with pythonPackages; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-asyncio
     pytest-cov-stub
