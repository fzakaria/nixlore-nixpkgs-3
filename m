From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.alpha-ascii-nvim: init at 0-unstable-2026-12-04
Date: Mon, 28 Dec 2026 13:34:10 +0000
Message-ID: <608487.patch.cf2a06620090@nixpkgs.nixlore.dev>
In-Reply-To: <608487@nixpkgs.nixlore.dev>
References: <608487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608487/commits/cf2a0662009019615d8a081057b87af2f3fa3c3a
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nhattVim/alpha-ascii.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..610c86c6fe55 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -923,6 +923,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  alpha-ascii-nvim = buildVimPlugin {
+    pname = "alpha-ascii.nvim";
+    version = "0-unstable-2026-12-04";
+    src = fetchFromGitHub {
+      owner = "nhattVim";
+      repo = "alpha-ascii.nvim";
+      rev = "1e2fdb45b8420a47f43944f25f6df249ee801a66";
+      hash = "sha256-bObqetbS8P3v76VZRJI/9PPL2b1R1bi1Y4zPS3Nz8aU=";
+    };
+    meta.homepage = "https://github.com/nhattVim/alpha-ascii.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   alpha-nvim = buildVimPlugin {
     pname = "alpha-nvim";
     version = "0-unstable-2026-12-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e83c3876ee90..db481ba00d42 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -64,6 +64,7 @@ https://github.com/slashmili/alchemist.vim/,,
 https://github.com/dense-analysis/ale/,,
 https://github.com/vim-scripts/align/,,
 https://github.com/Vonr/align.nvim/,,
+https://github.com/nhattVim/alpha-ascii.nvim/,,
 https://github.com/goolord/alpha-nvim/,,
 https://github.com/ampcode/amp.nvim/,,
 https://github.com/anuvyklack/animation.nvim/,,
