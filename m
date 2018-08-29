From: =?utf-8?q?Johannes_L=C3=B6tzsch?= <git@johannesloetzsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-fireplace: init at 2018-06-01
Date: Wed, 29 Aug 2018 00:48:53 +0000
Message-ID: <45725.patch.ae8f34d68be6@nixpkgs.nixlore.dev>
In-Reply-To: <45725@nixpkgs.nixlore.dev>
References: <45725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45725/commits/ae8f34d68be649b381970500a3bb61548a91a7ac
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 5944dfc991de..f32c1795409f 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -2762,6 +2762,17 @@ self = rec {
 
   };
 
+  vim-fireplace = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "vim-fireplace-2018-06-01";
+    src = fetchgit {
+      url = "https://github.com/tpope/vim-fireplace";
+      rev = "1ef0f0726cadd96547a5f79103b66339f170da02";
+      sha256 = "0ihhd34bl98xssa602386ji013pjj6xnkgww3y2wg73sx2nk6qc4";
+    };
+    dependencies = [];
+
+  };
+
   vim-flagship = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-flagship-2018-07-24";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 32a9a6216016..f2a46ee8a806 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -233,6 +233,7 @@
 "github:tpope/vim-commentary"
 "github:tpope/vim-dispatch"
 "github:tpope/vim-eunuch"
+"github:tpope/vim-fireplace"
 "github:tpope/vim-flagship"
 "github:tpope/vim-fugitive"
 "github:tpope/vim-pathogen"
