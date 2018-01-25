From: "Anders Sildnes" <andsild@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] vim-plugins/tabpagebuffer: init
Date: Thu, 25 Jan 2018 16:20:05 +0000
Message-ID: <34260.patch.45ab7091a775@nixpkgs.nixlore.dev>
In-Reply-To: <34260@nixpkgs.nixlore.dev>
References: <34260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34260/commits/45ab7091a775dbd29c74887bd67cc6e97a34d66b
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index ca7234087e4e..bc52e67a89b0 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -96,6 +96,7 @@ rec {
   supertab            = Supertab;
   syntastic           = Syntastic;
   tabular             = Tabular;
+  tabpagebuffer       = tabpagebuffer-vim;
   tagbar              = Tagbar;
   thumbnail           = thumbnail-vim;
   tmux-navigator      = vim-tmux-navigator;
@@ -1927,6 +1928,17 @@ rec {
 
   };
 
+  tabpagebuffer-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "tabpagebuffer-vim-2014-09-30";
+    src = fetchgit {
+      url = "https://github.com/shougo/tabpagebuffer.vim";
+      rev = "4d95c3e6fa5ad887498f4cbe486c11e39d4a1fbc";
+      sha256 = "1z6zlpzkhwy1p2pmx9qrwb91dp9v4yi8jrdvm1if2k79ij4sl08f";
+    };
+    dependencies = [];
+
+  };
+
   unite-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "unite-vim-2017-12-06";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 141fc21facf2..5f227e2638dc 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -240,6 +240,7 @@
 "xterm-color-table"
 "zeavim"
 "github:shougo/denite.nvim"
+"github:shougo/tabpagebuffer.vim"
 "github:shougo/neomru.vim"
 "github:shougo/echodoc.vim"
 "github:shougo/context_filetype.vim"
