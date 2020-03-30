From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: add frazrepo/vim-rainbow
Date: Mon, 30 Mar 2020 09:41:04 +0000
Message-ID: <83762.patch.8af63fab6cb4@nixpkgs.nixlore.dev>
In-Reply-To: <83762@nixpkgs.nixlore.dev>
References: <83762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83762/commits/8af63fab6cb42f08f52bbe360537f691d99380bf
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index cc89e861b8a1..4b6d9e9a9ea9 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -5151,6 +5151,17 @@ let
     };
   };
 
+    vim-rainbow = buildVimPluginFrom2Nix {
+    pname = "vim-rainbow";
+    version = "2019-01-13";
+    src = fetchFromGitHub {
+      owner = "frazrepo";
+      repo = "vim-rainbow";
+      rev = "a6c7fd5a2b0193b5dbd03f62ad820b521dea3290";
+      sha256 = "1cwgmh7h3gy69ig5s39mwxipgv6p6bvz38acb022h9apsq2bf5nf";
+    };
+  };
+
   vim-repeat = buildVimPluginFrom2Nix {
     pname = "vim-repeat";
     version = "2019-11-13";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 1d84a86f847f..239a49686195 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -103,6 +103,7 @@ fenetikm/falcon
 fisadev/vim-isort
 flazz/vim-colorschemes
 floobits/floobits-neovim
+frazrepo/vim-rainbow
 freitass/todo.txt-vim
 frigoeu/psc-ide-vim
 fsharp/vim-fsharp
