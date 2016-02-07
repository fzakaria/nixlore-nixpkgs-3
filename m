From: "Ian Grant Jeffries" <ian@housejeffries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: add vinegar
Date: Sun, 07 Feb 2016 06:41:03 +0000
Message-ID: <12859.patch.e4c9fa40a671@nixpkgs.nixlore.dev>
In-Reply-To: <12859@nixpkgs.nixlore.dev>
References: <12859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12859/commits/e4c9fa40a6712151e1ea65604a18d6e8f2c65c9f
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 59a46ea7bf8a..cf3eb8d09f37 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -1586,6 +1586,17 @@ rec {
 
   };
 
+  vinegar = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "vinegar-2016-01-30";
+    src = fetchgit {
+      url = "git://github.com/tpope/vim-vinegar";
+      rev = "75fc3824bc09053f22735d6726c5cfd614c15642";
+      sha256 = "19fc1487169f1d8941ffddda1ffadd842ef4a773de2d32536eae52cf494154a6";
+    };
+    dependencies = [];
+
+  };
+
   vundle = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vundle-2015-11-04";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 207eed69160c..a4dca009cdd9 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -122,4 +122,5 @@
 "vim-webdevicons"
 "vim2hs"
 "vimwiki"
+"vinegar"
 "vundle"
