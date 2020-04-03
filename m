From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-markdown-preview:init at2019-01-29
Date: Fri, 03 Apr 2020 21:12:46 +0000
Message-ID: <84213.patch.25264b197e47@nixpkgs.nixlore.dev>
In-Reply-To: <84213@nixpkgs.nixlore.dev>
References: <84213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84213/commits/25264b197e479d4007ffc34e7d20e72a721c4524
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relies on pandoc + live-server
---
 pkgs/misc/vim-plugins/generated.nix    | 11 +++++++++++
 pkgs/misc/vim-plugins/overrides.nix    | 14 ++++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 3 files changed, 26 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 68d2aae23ce4..6b0cbcd6b6f0 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2311,6 +2311,17 @@ let
     };
   };
 
+  nvim-markdown-preview = buildVimPluginFrom2Nix {
+    pname = "nvim-markdown-preview";
+    version = "2019-01-29";
+    src = fetchFromGitHub {
+      owner = "davidgranstrom";
+      repo = "nvim-markdown-preview";
+      rev = "9914aae9c1736212f88f1893d14bfe69400443f0";
+      sha256 = "1kc74y9wd6ipz82ry7c3vzi4r65b817wiwcgf7q0632qxxczqdxr";
+    };
+  };
+
   nvim-terminal-lua = buildVimPluginFrom2Nix {
     pname = "nvim-terminal-lua";
     version = "2019-10-17";
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 28aabd1baa01..84028d69fa58 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -12,6 +12,9 @@
 , buildVimPluginFrom2Nix
 , nodePackages
 
+# required by plenty of markdown viewers
+, pandoc
+
 # coc-go dependency
 , go
 
@@ -416,6 +419,17 @@ self: super: {
     dependencies = with super; [ ultisnips ];
   });
 
+  nvim-markdown-preview = super.nvim-markdown-preview.overrideAttrs(old: {
+    buildInputs = [ nodePackages.live-server pandoc ];
+    preFixup = ''
+      substituteInPlace $out/share/vim-plugins/nvim-markdown-preview/ftplugin/markdown.vim --replace "executable('live-server')" \
+          "executable('${nodePackages.live-server}/bin/live-server')"
+
+      substituteInPlace $out/share/vim-plugins/nvim-markdown-preview/autoload/markdown.vim --replace "live-server" \
+          "${nodePackages.live-server}/bin/live-server"
+      '';
+  });
+
   fzf-vim = super.fzf-vim.overrideAttrs(old: {
     dependencies = [ self.fzfWrapper ];
   });
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index f2a68ab5a79b..eeba30d1b35b 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -64,6 +64,7 @@ dannyob/quickfixstatus
 darfink/starsearch.vim
 dart-lang/dart-vim-plugin
 david-a-wheeler/vim-metamath
+davidgranstrom/nvim-markdown-preview
 davidhalter/jedi-vim
 dcharbon/vim-flatbuffers
 dense-analysis/ale
