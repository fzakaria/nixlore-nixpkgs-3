From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bierner.markdown-checkbox: init at 0.1.3
Date: Thu, 30 Apr 2020 09:54:17 +0000
Message-ID: <86385.patch.9bdf51d94594@nixpkgs.nixlore.dev>
In-Reply-To: <86385@nixpkgs.nixlore.dev>
References: <86385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86385/commits/9bdf51d945942943ed3335e690f45f631376a6d6
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds checkbox / task list support to VS Code's built-in markdown
preview.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..781193d2158f 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -36,6 +36,18 @@ in
     };
   };
 
+  bierner.markdown-checkbox = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "markdown-checkbox";
+      publisher = "bierner";
+      version = "0.1.3";
+      sha256 = "1zl32jq59phr0w0q3b9w0dhlvr2fgbsycx8zn99swf594rjpkyw5";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   cmschuetz12.wal = buildVscodeMarketplaceExtension {
     mktplcRef = {
         name = "wal";
