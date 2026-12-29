From: "arduinohatesme" <awmcmillan128@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.matchparen-nvim: init at 2.6.0
Date: Tue, 29 Dec 2026 21:02:53 +0000
Message-ID: <609113.patch.6c0f92defba2@nixpkgs.nixlore.dev>
In-Reply-To: <609113@nixpkgs.nixlore.dev>
References: <609113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609113/commits/6c0f92defba2ca5e2d792c2e5fd5a3f3b7c03895
X-GitHub-Login: arduinohatesme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/monkoose/matchparen.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  4 ++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0c6c7cc85648..2a589aa9c305 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9930,6 +9930,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  matchparen-nvim = buildVimPlugin {
+    pname = "matchparen.nvim";
+    version = "2.6.0";
+    src = fetchFromGitHub {
+      owner = "monkoose";
+      repo = "matchparen.nvim";
+      tag = "v2.6.0";
+      hash = "sha256-eqHK8Z6s5o80P+1mhVPrY4WmzZygLBbEioDtMrP7tdg=";
+    };
+    meta.homepage = "https://github.com/monkoose/matchparen.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   material-nvim = buildVimPlugin {
     pname = "material.nvim";
     version = "0-unstable-2026-02-23";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4b92fff20f7a..41c355be9d23 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -708,6 +708,10 @@ https://github.com/jay-babu/mason-nvim-dap.nvim/,,
 https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim/,,
 https://github.com/mason-org/mason.nvim/,,
 https://github.com/vim-scripts/matchit.zip/,,
+https://github.com/MeanderingProgrammer/matchparen.nvim/,,
+https://github.com/MeanderingProgrammer/matchparen.nvim/,,
+https://github.com/monkoose/matchparen.nvim/,,
+https://github.com/monkoose/matchparen.nvim/,,
 https://github.com/marko-cerovac/material.nvim/,,
 https://github.com/kaicataldo/material.vim/,,
 https://github.com/mattn/calendar-vim/,,mattn-calendar-vim
