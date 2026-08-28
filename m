From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] vimPlugins.atlas-nvim: 0.9.8 -> 0.10.0
Date: Fri, 28 Aug 2026 20:54:33 +0000
Message-ID: <557507.patch.9b9d206e20ea@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/9b9d206e20ea00cce429171e8950f1f1e20f6cfa
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205433.VpjtFNVuXp8Z9bM3OItk2lTI36HDAyHUwqVfeTFi-lg@z>

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c7ce75c5a4b2..d5de394c6254 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1303,12 +1303,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.9.8";
+    version = "0.10.0";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.9.8";
-      hash = "sha256-Zgwyf/6raN/JJw+7gmMKB+zn5kNvNrfV/nA4ZclP1Jw=";
+      tag = "0.10.0";
+      hash = "sha256-LNxeUiZCEr+E2pPGxjsEqtQK4Izi8pGTfpJLMcizDeE=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9e87b1c7cce7..c103e6a1a9c2 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -262,6 +262,7 @@ assertNoAdditions {
   };
 
   atlas-nvim = super.atlas-nvim.overrideAttrs {
+    buildInputs = [ neovim-unwrapped ];
     nvimSkipModules = [
       # Requires Diffview plugin initialization to populate DiffviewGlobal.
       "atlas.pulls.diff.diffview.keymaps"
