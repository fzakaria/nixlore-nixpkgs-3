From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] markitdown-mcp: 0.1.8 -> 0.1.10
Date: Fri, 01 Jan 2027 22:23:00 +0000
Message-ID: <610323.patch.8916150c536c@nixpkgs.nixlore.dev>
In-Reply-To: <610323@nixpkgs.nixlore.dev>
References: <610323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610323/commits/8916150c536c233238bc7a91cc46211ccf74d24d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/markitdown/compare/v0.1.8...v0.1.10

Changelog: https://github.com/microsoft/markitdown/releases/tag/v0.1.10
---
 pkgs/by-name/ma/markitdown-mcp/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index 4ba8157451bb..73b75afec377 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -7,14 +7,14 @@
 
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
@@ -36,6 +36,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "markitdown_mcp"
   ];
 
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
