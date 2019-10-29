From: "Galen Abell" <galen@galenabell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] vimPlugins.vim-clojure-static: init at 2017-10-23
Date: Tue, 29 Oct 2019 11:46:31 +0000
Message-ID: <72241.patch.f20ab00dd31d@nixpkgs.nixlore.dev>
In-Reply-To: <72241@nixpkgs.nixlore.dev>
References: <72241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72241/commits/f20ab00dd31d394b9da9e624dad8aebf0648aa21
X-GitHub-Login: gjabell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 1840d406c99b..4ccc4c5b78b6 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3225,6 +3225,17 @@ let
     };
   };
 
+  vim-clojure-static = buildVimPluginFrom2Nix {
+    pname = "vim-clojure-static";
+    version = "2017-10-23";
+    src = fetchFromGitHub {
+      owner = "guns";
+      repo = "vim-clojure-static";
+      rev = "fae5710a0b79555fe3296145be4f85148266771a";
+      sha256 = "0s98qrhv7xh7bvh8bm1vaxpw3n2mcxayay3k90ibgjrv1jpyvzx7";
+    };
+  };
+
   vim-closetag = buildVimPluginFrom2Nix {
     pname = "vim-closetag";
     version = "2019-02-14";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 6f2413955bff..aae059a0d0c7 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -106,6 +106,7 @@ google/vim-jsonnet
 google/vim-maktaba
 gregsexton/gitv
 guns/vim-clojure-highlight
+guns/vim-clojure-static
 guns/xterm-color-table.vim
 hashivim/vim-terraform
 haya14busa/incsearch-easymotion.vim
