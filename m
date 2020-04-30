From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bierner.markdown-preview-github-styles: init at 0.1.6
Date: Thu, 30 Apr 2020 10:11:14 +0000
Message-ID: <86389.patch.b758754c6742@nixpkgs.nixlore.dev>
In-Reply-To: <86389@nixpkgs.nixlore.dev>
References: <86389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86389/commits/b758754c6742103cb8bb898e346fa25da49d62a7
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes VS Code's built-in markdown preview to match Github's styling.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..13d0d1e942de 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -36,6 +36,18 @@ in
     };
   };
 
+  bierner.markdown-preview-github-styles = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "markdown-preview-github-styles";
+      publisher = "bierner";
+      version = "0.1.6";
+      sha256 = "1plj6a1hgbhb740zbw4pbnk7919cx1s6agf5xiiqbb9485x2pqiw";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   cmschuetz12.wal = buildVscodeMarketplaceExtension {
     mktplcRef = {
         name = "wal";
