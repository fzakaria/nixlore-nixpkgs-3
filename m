From: "James Cunningham" <me@jamescun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim plugins: add dracula theme
Date: Thu, 10 Nov 2016 16:27:57 +0000
Message-ID: <20313.patch.5dee508acff1@nixpkgs.nixlore.dev>
In-Reply-To: <20313@nixpkgs.nixlore.dev>
References: <20313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20313/commits/5dee508acff13d3f54443565a0af8dde4d3217b1
X-GitHub-Login: jamescun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 10 ++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index f9ea101d3eb0..2cd10593aeb4 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -520,6 +520,16 @@ rec {
 
   };
 
+  dracula = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "dracula-2016-09-21";
+    src = fetchgit {
+      url = "git://github.com/dracula/vim";
+      rev = "926dfbab01128322f6326bdd10de2856b1fa3232";
+      sha256 = "1kqd367qa2dnz3qf10lyw7hacahylc94axc6f6f5nw4cklm1g8yv";
+    };
+    dependencies = [];
+  };
+
   vim-jade = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-jade-2016-10-31";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 263970be386a..b7e33a71ff83 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -35,6 +35,7 @@
 "github:ctrlpvim/ctrlp.vim"
 "github:derekelkins/agda-vim"
 "github:digitaltoad/vim-jade"
+"github:dracula/vim"
 "github:eagletmt/neco-ghc"
 "github:eikenb/acp"
 "github:elmcast/elm-vim"
