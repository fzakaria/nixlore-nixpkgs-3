From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] neovimUtils.grammarToPlugin: drop unused plugin hooks
Date: Mon, 23 Nov 2026 02:24:31 +0000
Message-ID: <591944.patch.211e82e7f40b@nixpkgs.nixlore.dev>
In-Reply-To: <591944@nixpkgs.nixlore.dev>
References: <591944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591944/commits/211e82e7f40b44f943151144eb927535f2ac4329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix | 84 +++++++++++-----------
 1 file changed, 41 insertions(+), 43 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 31836dd316f8..add1a6068c23 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -11,8 +11,6 @@
   wrapNeovimUnstable,
 }:
 let
-  inherit (vimUtils) toVimPlugin;
-
   /*
     transform all plugins into an attrset
     { optional = bool; plugin = package; }
@@ -300,47 +298,47 @@ let
         name = toGrammarName grammar;
       in
 
-      (toVimPlugin (
-        stdenv.mkDerivation (finalAttrs: {
-          pname = "nvim-treesitter-grammar-${name}";
-          inherit (grammar) version;
-
-          origGrammar = grammar;
-          grammarName = name;
-
-          # Queries for nvim-treesitter's (not just tree-sitter's) officially
-          # supported languages are bundled with nvim-treesitter
-          # Queries from repositories for such languages are incompatible
-          # with nvim's implementation of treesitter.
-          #
-          # We try our best effort to only include queries for niche languages
-          # (there are grammars for them in nixpkgs, but they're in
-          # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
-          # only includes officially supported languages)
-          #
-          # To use grammar for a niche language, users usually do:
-          #   packages.all.start = with final.vimPlugins; [
-          #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
-          #   ]
-          #
-          # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
-          installQueries = !isNvimGrammar grammar;
-
-          dontUnpack = true;
-          __structuredAttrs = true;
-
-          nativeBuildInputs = [ toNvimTreesitterGrammar ];
-
-          passthru = grammar.passthru or { } // {
-            isTreesitterGrammar = true;
-          };
-
-          meta = {
-            platforms = lib.platforms.all;
-          }
-          // grammar.meta;
-        })
-      ));
+      stdenv.mkDerivation (finalAttrs: {
+        name = "vimplugin-${finalAttrs.pname}-${finalAttrs.version}";
+        pname = "nvim-treesitter-grammar-${name}";
+        inherit (grammar) version;
+
+        origGrammar = grammar;
+        grammarName = name;
+
+        # Queries for nvim-treesitter's (not just tree-sitter's) officially
+        # supported languages are bundled with nvim-treesitter
+        # Queries from repositories for such languages are incompatible
+        # with nvim's implementation of treesitter.
+        #
+        # We try our best effort to only include queries for niche languages
+        # (there are grammars for them in nixpkgs, but they're in
+        # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
+        # only includes officially supported languages)
+        #
+        # To use grammar for a niche language, users usually do:
+        #   packages.all.start = with final.vimPlugins; [
+        #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
+        #   ]
+        #
+        # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+        installQueries = !isNvimGrammar grammar;
+
+        dontUnpack = true;
+        __structuredAttrs = true;
+
+        nativeBuildInputs = [ toNvimTreesitterGrammar ];
+
+        passthru = grammar.passthru or { } // {
+          isTreesitterGrammar = true;
+          vimPlugin = true;
+        };
+
+        meta = {
+          platforms = lib.platforms.all;
+        }
+        // grammar.meta;
+      });
 
   /*
     Fork of vimUtils.packDir that additionally generates a propagated-build-inputs-file that
