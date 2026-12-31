From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] hx-lsp: enable version check
Date: Thu, 31 Dec 2026 11:24:33 +0000
Message-ID: <609787.patch.91f1a02eaa86@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/91f1a02eaa86a560a97866a302769a5df537fa3b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112433.yyuUAhC8au6-64S7v8Y9D5-584c1iNLQLWQ0LCcch2A@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I557e132da1e29b15b3dbe74b658a39f36a6a6964
---
 pkgs/by-name/hx/hx-lsp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hx/hx-lsp/package.nix b/pkgs/by-name/hx/hx-lsp/package.nix
index 65a837577621..41062c34a70b 100644
--- a/pkgs/by-name/hx/hx-lsp/package.nix
+++ b/pkgs/by-name/hx/hx-lsp/package.nix
@@ -17,6 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-fR5KUm1o10xHrwBv5pPWYe5hpGOp4QKoHZ2dQYlhDCY=";
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   meta = {
     description = "LSP tool providing custom code snippets and Code Actions for Helix Editor";
