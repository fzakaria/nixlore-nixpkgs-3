From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] vimPlugins.diffbandit-nvim: init at 0.5.0
Date: Fri, 18 Dec 2026 23:02:55 +0000
Message-ID: <604439.patch.79fed40affe9@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/79fed40affe92aba0431eee7dda84a81ab9a9faa
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CoreyKaylor/diffbandit.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5c2d09aa47d6..302e2af3851e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5348,6 +5348,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  diffbandit-nvim = buildVimPlugin {
+    pname = "diffbandit.nvim";
+    version = "0.5.0";
+    src = fetchFromGitHub {
+      owner = "CoreyKaylor";
+      repo = "diffbandit.nvim";
+      tag = "v0.5.0";
+      hash = "sha256-n8tUn0i2jyTj6SHSaBumeYpRWZXWj8q0qHogRStQCwo=";
+    };
+    meta.homepage = "https://github.com/CoreyKaylor/diffbandit.nvim/";
+    meta.license = getLicenseFromSpdxId "Apache-2.0";
+    meta.hydraPlatforms = [ ];
+  };
+
   diffs-nvim = buildVimPlugin {
     pname = "diffs.nvim";
     version = "0.4.0";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 3022bcca37e6..9a684e7212eb 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -380,6 +380,7 @@ https://github.com/onsails/diaglist.nvim/,,
 https://github.com/nvim-lua/diagnostic-nvim/,,
 https://github.com/3rd/diagram.nvim/,,
 https://github.com/monaqa/dial.nvim/,,
+https://github.com/CoreyKaylor/diffbandit.nvim/,,
 https://github.com/barrettruth/diffs.nvim/,,
 https://github.com/dlyongemallo/diffview-plus.nvim/,,
 https://github.com/sindrets/diffview.nvim/,,
