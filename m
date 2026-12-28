From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-prose: init at 0-unstable-2026-11-12
Date: Mon, 28 Dec 2026 13:35:02 +0000
Message-ID: <608489.patch.1c714f61710f@nixpkgs.nixlore.dev>
In-Reply-To: <608489@nixpkgs.nixlore.dev>
References: <608489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608489/commits/1c714f61710f03d3574dbd9fed3537e0ebec3bab
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/skwee357/nvim-prose
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix | 10 ++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 25 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..9074e6960ea2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13775,6 +13775,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-prose = buildVimPlugin {
+    pname = "nvim-prose";
+    version = "0-unstable-2026-11-12";
+    src = fetchFromGitHub {
+      owner = "skwee357";
+      repo = "nvim-prose";
+      rev = "f146a8f9a66eef539b4b16def6b4a2c3e5d45f4a";
+      hash = "sha256-55lsETK1d2Jn/0VkZuo1dHk/eP4KTg5oNPp09ivPquM=";
+    };
+    meta.homepage = "https://github.com/skwee357/nvim-prose/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-remote-containers = buildVimPlugin {
     pname = "nvim-remote-containers";
     version = "0-unstable-2023-12-22";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d1e3aaac203b..ff85b211bc98 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3556,6 +3556,16 @@ assertNoAdditions {
     };
   });
 
+  nvim-prose = super.nvim-prose.overrideAttrs {
+    nvimSkipModules = [
+      # Optional lualine integration components; they extend
+      # lualine.component at the top level and are only usable with
+      # lualine-nvim on the runtimepath.
+      "lualine.components.prose_reading_time"
+      "lualine.components.prose_word_count"
+    ];
+  };
+
   nvim-remote-containers = super.nvim-remote-containers.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.unfree;
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e83c3876ee90..09863f7e3a05 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -983,6 +983,7 @@ https://github.com/julienvincent/nvim-paredit/,,
 https://github.com/gpanders/nvim-parinfer/,,
 https://github.com/gennaro-tedesco/nvim-peekup/,,
 https://github.com/yorickpeterse/nvim-pqf/,,
+https://github.com/skwee357/nvim-prose/,,
 https://github.com/jamestthompson3/nvim-remote-containers/,,
 https://github.com/olrtg/nvim-rename-state/,,
 https://github.com/duane9/nvim-rg/,,
