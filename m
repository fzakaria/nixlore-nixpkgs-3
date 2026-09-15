From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] mcp-clickhouse: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:05 +0000
Message-ID: <563493.patch.169c1e7be27f@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/169c1e7be27f006082269ebedd13d287a6a0a862
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
