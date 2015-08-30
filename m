From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: replace unmaintained vim-golang with vim-go
Date: Sun, 30 Aug 2015 14:14:49 +0000
Message-ID: <9556.patch.25f19c2725a4@nixpkgs.nixlore.dev>
In-Reply-To: <9556@nixpkgs.nixlore.dev>
References: <9556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9556/commits/25f19c2725a4eb1b29630dfea63b9c56f91a4b51
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 22 +++++++++++-----------
 pkgs/misc/vim-plugins/vim-plugin-names |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index f24058a468ee..e57d498411ec 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -420,6 +420,17 @@ rec {
 
   };
 
+  vim-go = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "vim-go-2015-08-12";
+    src = fetchgit {
+      url = "git://github.com/fatih/vim-go";
+      rev = "5048bdbebcffb296aa60b4c21c44ae8276244539";
+      sha256 = "1k9r6zdlb553d8zhhswbjph4fa6n17qdvc8zz0cix6h2lw9dr9mj";
+    };
+    dependencies = [];
+
+  };
+
   idris-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "idris-vim-2015-08-14";
     src = fetchgit {
@@ -508,17 +519,6 @@ rec {
 
   };
 
-  vim-golang = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-golang-2014-08-06";
-    src = fetchgit {
-      url = "git://github.com/jnwhiteh/vim-golang";
-      rev = "e6d0c6a72a66af2674b96233c4747661e0f47a8c";
-      sha256 = "1231a2eff780dbff4f885fcb4f656f7dd70597e1037ca800470de03bf0c5e7af";
-    };
-    dependencies = [];
-
-  };
-
   vim-xdebug = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-xdebug-2012-08-15";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index d6b731783d1d..5123e5a72b68 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -29,6 +29,7 @@
 "github:christoomey/vim-tmux-navigator"
 "github:eagletmt/neco-ghc"
 "github:esneider/YUNOcommit.vim"
+"github:fatih/vim-go"
 "github:idris-hackers/idris-vim"
 "github:itchyny/calendar.vim"
 "github:itchyny/thumbnail.vim"
@@ -37,7 +38,6 @@
 "github:jeetsukumaran/vim-buffergator"
 "github:jgdavey/tslime.vim"
 "github:jistr/vim-nerdtree-tabs"
-"github:jnwhiteh/vim-golang"
 "github:joonty/vim-xdebug"
 "github:justincampbell/vim-eighties"
 "github:latex-box-team/latex-box"
