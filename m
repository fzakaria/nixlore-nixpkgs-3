From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.unite: Init at 2015-08-29
Date: Sat, 29 Aug 2015 02:35:12 +0000
Message-ID: <9507.patch.cd142cea4f80@nixpkgs.nixlore.dev>
In-Reply-To: <9507@nixpkgs.nixlore.dev>
References: <9507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9507/commits/cd142cea4f80858bc1e935c1e00ae860c425052b
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unite works nicely together with vimshell.
---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index e57d498411ec..8799ff867c14 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -1089,6 +1089,17 @@ rec {
 
   };
 
+  unite = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "unite-2015-08-29";
+    src = fetchgit {
+      url = "git://github.com/shougo/unite.vim";
+      rev = "7e1152d8fec124a07c7ea953b792dec3816a97f8";
+      sha256 = "8284ad86ac3fa130a96618292da2a49421d726174a329b32a8d9fd020b8cfc8b";
+    };
+    dependencies = [];
+
+  };
+
   vim-addon-actions = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-addon-actions-2014-09-22";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 5123e5a72b68..50688011aa46 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -51,6 +51,7 @@
 "github:shougo/neocomplete.vim"
 "github:shougo/neosnippet-snippets"
 "github:shougo/neosnippet.vim"
+"github:shuogo/unite.vim"
 "github:shougo/vimproc.vim"
 "github:shougo/vimshell.vim"
 "github:takac/vim-hardtime"
