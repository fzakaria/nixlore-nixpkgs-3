From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] oterm: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:03 +0000
Message-ID: <563493.patch.16fcc392995b@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/16fcc392995bb3924337be2694d1e237670eda90
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071503.Jizl4kkDvbnKNrItB3yF8PQaK9WIE4amRruVLcSkEFw@z>

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/ot/oterm/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index 6f94c19f9876..41c1303e107f 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -8,15 +8,7 @@
   nix-update-script,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # mcp v2 breaks fastmcp-slim
-      mcp = final.mcp_1;
-    }
-  );
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oterm";
   version = "0.26.1";
   pyproject = true;
@@ -30,10 +22,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  build-system = with pythonPackages; [ hatchling ];
+  build-system = with python3Packages; [ hatchling ];
 
   dependencies =
-    with pythonPackages;
+    with python3Packages;
     [
       aiosql
       aiosqlite
