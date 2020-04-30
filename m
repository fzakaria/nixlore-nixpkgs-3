From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.streetsidesoftware.code-spell-checker: init at 1.8.0
Date: Thu, 30 Apr 2020 11:26:20 +0000
Message-ID: <86397.patch.d3bcf61ffa1a@nixpkgs.nixlore.dev>
In-Reply-To: <86397@nixpkgs.nixlore.dev>
References: <86397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86397/commits/d3bcf61ffa1ade5628929f4938418ece3d044c16
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spelling checker for source code.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..602b41955e23 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -178,6 +178,18 @@ in
     };
   };
 
+  streetsidesoftware.code-spell-checker = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "code-spell-checker";
+      publisher = "streetsidesoftware";
+      version = "1.8.0";
+      sha256 = "189daplk4hsj0jza2ck95g65hg3f9rm39cn2swrhi6z6li4xc7y7";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   vscodevim.vim = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "vim";
