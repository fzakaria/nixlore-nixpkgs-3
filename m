From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] mcp-clickhouse: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:05 +0000
Message-ID: <563493.patch.7a0ef2e1277b@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/7a0ef2e1277b669906d6d3e4bcb29b5135ec7757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071505.n-iGfRK6uihCn-m-Hp4dRJLbCkDlksaI0PdilW_CyN8@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/mc/mcp-clickhouse/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-clickhouse/package.nix b/pkgs/by-name/mc/mcp-clickhouse/package.nix
index ca11e253e578..80fd041a961e 100644
--- a/pkgs/by-name/mc/mcp-clickhouse/package.nix
+++ b/pkgs/by-name/mc/mcp-clickhouse/package.nix
@@ -6,15 +6,7 @@
   nixosTests,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # Necessary until fastmcp works with mcp 2.x
-      mcp = final.mcp_1;
-    }
-  );
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-clickhouse";
   version = "0.6.0";
   pyproject = true;
@@ -26,11 +18,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     hash = "sha256-IwtH6YWzMpLVKUt+62nwvOt91OklGlmi08VFIgi03X0=";
   };
 
-  build-system = with pythonPackages; [
+  build-system = with python3Packages; [
     hatchling
   ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     cachetools
     clickhouse-connect
     fastmcp
