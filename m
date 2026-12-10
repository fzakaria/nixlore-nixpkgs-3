From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.blender-nvim: init at 0-unstable-2026-05-07
Date: Thu, 10 Dec 2026 19:36:49 +0000
Message-ID: <600468.patch.ee46cc38793b@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/ee46cc38793bcffa96dcbe49da36b576afa33244
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193649.i2hs2HO6_vSYeSLgUobLf0C1DfzFclQRy4lq_K9gzXQ@z>

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  7 +++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 22 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ecc13e4ebf55..965fb866396b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1819,6 +1819,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  blender-nvim = buildVimPlugin {
+    pname = "blender.nvim";
+    version = "0-unstable-2026-05-07";
+    src = fetchFromGitHub {
+      owner = "b0o";
+      repo = "blender.nvim";
+      rev = "7017462b01a286c3297d4119ac383f05adf3d1b6";
+      hash = "sha256-ifPYymKr9VSuQPpLmpt/1tbbDsmTP7N3RulNWL+mb+Q=";
+    };
+    meta.homepage = "https://github.com/b0o/blender.nvim/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   blink-calc = buildVimPlugin {
     pname = "blink-calc";
     version = "0-unstable-2026-06-22";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a4e94b4471ee..00227a950e68 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -380,6 +380,13 @@ assertNoAdditions {
     };
   });
 
+  blender-nvim = super.blender-nvim.overrideAttrs {
+    dependencies = with self; [
+      nui-nvim
+      nui-components-nvim
+    ];
+  };
+
   blink-calc = super.blink-calc.overrideAttrs {
     dependencies = [ self.blink-cmp ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ba8b8a4fac21..2fbee9d61607 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -128,6 +128,7 @@ https://github.com/LunarVim/bigfile.nvim/,,
 https://github.com/metalelf0/black-metal-theme-neovim/,,
 https://github.com/FabijanZulj/blame.nvim/,,
 https://github.com/z4p5a9/blamer.nvim/,,
+https://github.com/b0o/blender.nvim/,,
 https://github.com/joelazar/blink-calc/,,
 https://github.com/Kaiser-Yang/blink-cmp-avante/,,
 https://github.com/disrupted/blink-cmp-conventional-commits/,,
