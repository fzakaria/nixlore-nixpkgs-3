From: "Matt Snider" <matt.snider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.ncm2-tagprefix: init at 2018-11-08
Date: Mon, 06 Apr 2020 20:11:01 +0000
Message-ID: <84506.patch.ce493a6e0b34@nixpkgs.nixlore.dev>
In-Reply-To: <84506@nixpkgs.nixlore.dev>
References: <84506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84506/commits/ce493a6e0b3410f2b15b28abdd66d96293541566
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 68d2aae23ce4..8e9999a81430 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2047,6 +2047,17 @@ let
     };
   };
 
+  ncm2-tagprefix = buildVimPluginFrom2Nix {
+    pname = "ncm2-tagprefix";
+    version = "2018-11-08";
+    src = fetchFromGitHub {
+      owner = "ncm2";
+      repo = "ncm2-tagprefix";
+      rev = "6bff80cbd3edb02a0c91a26820606d0dcbfeb3bd";
+      sha256 = "0a3dgvs3jflhh5015jw7iahlblvnlq7vllh9avwh9pggd7zwc42k";
+    };
+  };
+
   neocomplete-vim = buildVimPluginFrom2Nix {
     pname = "neocomplete-vim";
     version = "2020-01-23";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index f2a68ab5a79b..f1163c46ed5a 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -304,6 +304,7 @@ ncm2/ncm2-bufword
 ncm2/ncm2-jedi
 ncm2/ncm2-path
 ncm2/ncm2-tmux
+ncm2/ncm2-tagprefix
 ncm2/ncm2-ultisnips
 ndmitchell/ghcid
 neoclide/coc-css
