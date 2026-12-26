From: "Carman Fu" <huivioemp1bs@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.transpose-words: init at 1.1
Date: Sat, 26 Dec 2026 09:05:54 +0000
Message-ID: <607557.patch.98e215792bfb@nixpkgs.nixlore.dev>
In-Reply-To: <607557@nixpkgs.nixlore.dev>
References: <607557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607557/commits/98e215792bfbf78b468baa9e62428e8c2ff65e09
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vim-scripts/transpose-words
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5c2d09aa47d6..75e86d3f83d3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18544,6 +18544,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  transpose-words = buildVimPlugin {
+    pname = "transpose-words";
+    version = "1.1";
+    src = fetchFromGitHub {
+      owner = "vim-scripts";
+      repo = "transpose-words";
+      tag = "1.1";
+      hash = "sha256-r0K8xm8VGc1/PXUbmn+NW52IgBDziIhmoJEdJ88PTMY=";
+    };
+    meta.homepage = "https://github.com/vim-scripts/transpose-words/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   treesitter-modules-nvim = buildVimPlugin {
     pname = "treesitter-modules.nvim";
     version = "0-unstable-2026-10-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 3022bcca37e6..146ad60be65d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1323,6 +1323,7 @@ https://github.com/markonm/traces.vim/,,
 https://github.com/LeonHeidelbach/trailblazer.nvim/,,
 https://github.com/tjdevries/train.nvim/,,
 https://github.com/xiyaowong/transparent.nvim/,,
+https://github.com/vim-scripts/transpose-words/,,
 https://github.com/MeanderingProgrammer/treesitter-modules.nvim/,,
 https://github.com/Lingshinx/treesitter-select.nvim/,,
 https://github.com/Wansmer/treesj/,,
