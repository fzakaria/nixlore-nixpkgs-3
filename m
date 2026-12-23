From: "AnkurAlpha" <comp2ankur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.fimloom-nvim: init at 0.2.1-unstable-2026-12-22
Date: Wed, 23 Dec 2026 19:42:56 +0000
Message-ID: <606594.patch.61f143e0f4d8@nixpkgs.nixlore.dev>
In-Reply-To: <606594@nixpkgs.nixlore.dev>
References: <606594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606594/commits/61f143e0f4d8c2eff11df19edc773e8b4bb1e63f
X-GitHub-Login: AnkurAlpha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  8 ++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 23 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 07f4fb726749..aba0567b56e7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6119,6 +6119,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  fimloom-nvim = buildVimPlugin {
+    pname = "fimloom.nvim";
+    version = "0.2.1-unstable-2026-12-22";
+    src = fetchFromGitHub {
+      owner = "AnkurAlpha";
+      repo = "fimloom.nvim";
+      rev = "791b3d1a56f4a1d7dfe6349e1dd63a776d72531f";
+      hash = "sha256-qQZyresFwe3FkpQ6zJb5FkB9UwqeM+nzEx3Uf7t5NO8=";
+    };
+    meta.homepage = "https://github.com/AnkurAlpha/fimloom.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   fine-cmdline-nvim = buildVimPlugin {
     pname = "fine-cmdline.nvim";
     version = "0-unstable-2026-03-19";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e22a09fdd669..aa39b5c3dedd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1511,6 +1511,14 @@ assertNoAdditions {
     };
   });
 
+  fimloom-nvim = super.fimloom-nvim.overrideAttrs (old: {
+    runtimeDeps = [ curl ];
+    nvimRequireCheck = "fimloom";
+    meta = old.meta // {
+      maintainers = [ lib.maintainers.AnkurAlpha ];
+    };
+  });
+
   flash-nvim = super.flash-nvim.overrideAttrs {
     # Docs require lazyvim
     # dependencies = with self; [ lazy-nvim ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0c345314e1f5..3022bcca37e6 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -436,6 +436,7 @@ https://github.com/bogado/file-line/,,
 https://github.com/lewis6991/fileline.nvim/,,
 https://github.com/anoopkcn/filemarks.nvim/,,
 https://github.com/not-manu/filemention.nvim/,,
+https://github.com/AnkurAlpha/fimloom.nvim/,main,
 https://github.com/VonHeikemen/fine-cmdline.nvim/,,
 https://github.com/glacambre/firenvim/,,
 https://github.com/andviro/flake8-vim/,,
