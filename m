From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.neoterm: init at 2018-12-21
Date: Tue, 08 Jan 2019 21:06:25 +0000
Message-ID: <53670.patch.f7113786af54@nixpkgs.nixlore.dev>
In-Reply-To: <53670@nixpkgs.nixlore.dev>
References: <53670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53670/commits/f7113786af544323937c7d7dfe91e0acfa92f410
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index cdb747daca3c..628c128a3bee 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -1156,6 +1156,17 @@ let
     };
   };
 
+  neoterm = buildVimPluginFrom2Nix {
+    pname = "neoterm";
+    version = "2018-12-21";
+    src = fetchFromGitHub {
+      owner = "kassio";
+      repo = "neoterm";
+      rev = "d74b342a9bc84e4ca3f7e85cd773a08d0aa26fe9";
+      sha256 = "09ywfnm5imx98qx57vg7ih37jixzh2sm6769gvrjz7m6d8d016mn";
+    };
+  };
+
   neovim-sensible = buildVimPluginFrom2Nix {
     pname = "neovim-sensible";
     version = "2017-09-20";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 3881ea0c5df7..11ad882897a4 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -130,6 +130,7 @@ kana/vim-niceblock
 kana/vim-operator-replace
 kana/vim-operator-user
 kana/vim-tabpagecd
+kassio/neoterm
 kchmck/vim-coffee-script
 KeitaNakamura/neodark.vim
 keith/swift.vim
