From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] vscode-extensions.ms-vscode.js-debug: 1.140.1 -> 1.151.0
Date: Sat, 26 Dec 2026 20:31:45 +0000
Message-ID: <607759.patch.551bc3e1ff21@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/551bc3e1ff21f5bc2f0847fdf8713b718adc29ac
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-vscode.js-debug/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
index 91ff45a8f154..74f8f80b3c13 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
@@ -17,19 +17,19 @@ let
   vsix = stdenv.mkDerivation (finalAttrs: {
     name = "vscode-js-debug-${finalAttrs.version}.vsix";
     pname = "vscode-js-debug-vsix";
-    version = "1.140.1";
+    version = "1.151.0";
 
     src = fetchFromGitHub {
       owner = "microsoft";
       repo = "vscode-js-debug";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-gvzu9boRxFfBLhUeKqhxWd4P813xwIyN6GQQO/NwONY=";
+      hash = "sha256-6FmwaCz+5bnPyIWIHUx5sF/H2cZ91GqB2CCMw9rqOuY=";
     };
 
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-npm-deps";
       inherit (finalAttrs) src;
-      hash = "sha256-ogEtUqnKDCJeW9zHOPPA+yxUattshaqa7/gvmhpwJ6Y=";
+      hash = "sha256-Z2H/qmnS0cqImkhxWDZbE9cg29YEHAh7pPzm1/FyAq0=";
     };
     makeCacheWritable = true;
 
