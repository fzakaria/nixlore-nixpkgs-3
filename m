From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.nui-components-nvim: init at 1.5.3
Date: Thu, 10 Dec 2026 19:36:50 +0000
Message-ID: <600468.patch.e4c143dc6dd4@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/e4c143dc6dd423eba826c56ec8e87ffbb3fdd888
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193650.cDWBZnJUbYXovstPZfPAy8Lq9M7YOCL7QekR9MmGJrc@z>

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 965fb866396b..ed882129eb89 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12549,6 +12549,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nui-components-nvim = buildVimPlugin {
+    pname = "nui-components.nvim";
+    version = "1.5.3";
+    src = fetchFromGitHub {
+      owner = "grapp-dev";
+      repo = "nui-components.nvim";
+      tag = "v1.5.3";
+      hash = "sha256-7XGgwjZdpVNNoZlbU00V3fyrTmpzP8/FGhmwew43ZIs=";
+    };
+    meta.homepage = "https://github.com/grapp-dev/nui-components.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   numb-nvim = buildVimPlugin {
     pname = "numb.nvim";
     version = "1.3.0";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 00227a950e68..254f7292d54c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3249,6 +3249,10 @@ assertNoAdditions {
     dependencies = [ self.aniseed ];
   };
 
+  nui-components-nvim = super.nui-components-nvim.overrideAttrs {
+    dependencies = [ self.nui-nvim ];
+  };
+
   nvchad = super.nvchad.overrideAttrs {
     # You've signed up for a distro, providing dependencies.
     dependencies = with self; [
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 2fbee9d61607..d0177f90a8c7 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -894,6 +894,7 @@ https://github.com/alexvzyl/nordic.nvim/,,
 https://github.com/vigoux/notifier.nvim/,,
 https://github.com/yousefakbar/notmuch.nvim/,,
 https://github.com/jlesquembre/nterm.nvim/,,
+https://github.com/grapp-dev/nui-components.nvim/,,
 https://github.com/nacro90/numb.nvim/,,
 https://github.com/nvchad/nvchad/,,
 https://github.com/nvchad/ui/,,nvchad-ui
