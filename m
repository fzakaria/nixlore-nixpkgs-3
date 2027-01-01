From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] markitdown-mcp: 0.1.8 -> 0.1.10
Date: Fri, 01 Jan 2027 22:23:00 +0000
Message-ID: <610323.patch.f50caf29ac93@nixpkgs.nixlore.dev>
In-Reply-To: <610323@nixpkgs.nixlore.dev>
References: <610323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610323/commits/f50caf29ac9363dcf4e54692152ff625a0cba038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101222300.jN89XdDatiylJtALOrGds3PVCzDue1AVJBqljtUu8uw@z>

Diff: https://github.com/microsoft/markitdown/compare/v0.1.8...v0.1.10

Changelog: https://github.com/microsoft/markitdown/releases/tag/v0.1.10
---
 pkgs/by-name/ma/markitdown-mcp/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index 4ba8157451bb..6e55aca59867 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -7,18 +7,26 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "markitdown-mcp";
-  version = "0.1.8";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "markitdown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nOzhvIqyq5iV2pKeHqStKELFLRnTRF7+pbxHaV0XZ4s=";
+    hash = "sha256-I+9fj//PIqXYRJhSyu0nmeV4K8N2nQl1idgtUDmFXvY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/markitdown-mcp";
 
+  # MCP versions independently; track the monorepo release used by this package.
+  postPatch = ''
+    substituteInPlace src/markitdown_mcp/__about__.py \
+      --replace-fail \
+        '__version__ = "0.0.1a9"' \
+        '__version__ = "${finalAttrs.version}"'
+  '';
+
   build-system = [
     python3Packages.hatchling
   ];
@@ -36,6 +44,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "markitdown_mcp"
   ];
 
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
