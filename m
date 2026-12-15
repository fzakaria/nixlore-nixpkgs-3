From: =?utf-8?q?Hendrik_H=C3=BCls?= <151649116+hendrik-huels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.TypeScriptTeam.native-preview: init at 1.0.2
Date: Tue, 15 Dec 2026 20:29:37 +0000
Message-ID: <602942.patch.f821fe1dbc80@nixpkgs.nixlore.dev>
In-Reply-To: <602942@nixpkgs.nixlore.dev>
References: <602942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602942/commits/f821fe1dbc809ac9caf9d780ad49ffe170763680
X-GitHub-Login: hendrik-huels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4a88f6cb3cb9..88de6a1c0a6f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4984,6 +4984,21 @@ let
         };
       };
 
+      TypeScriptTeam.native-preview = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "native-preview";
+          publisher = "TypeScriptTeam";
+          version = "1.0.2";
+          hash = "sha256-frJeuCme0y40nNdYKicanKRbs8WoQUtj4X8qMuPnPKc=";
+        };
+        meta = {
+          changelog = "https://github.com/grafana/vscode-alloy/releases";
+          description = "TypeScript and JavaScript language support powered by the native TypeScript language server.";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=TypeScriptTeam.native-preview&ssr=false";
+          license = lib.licenses.asl20;
+        };
+      };
+
       tyriar.sort-lines = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "sort-lines";
