From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.crazy-coverage-nvim: init at 2.4.0
Date: Mon, 28 Dec 2026 14:01:43 +0000
Message-ID: <608500.patch.7b2d78bec042@nixpkgs.nixlore.dev>
In-Reply-To: <608500@nixpkgs.nixlore.dev>
References: <608500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608500/commits/7b2d78bec042356a1acae4403ee74f48fa8b0ef3
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mr-u0b0dy/crazy-coverage.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..063a8d316bc3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4352,6 +4352,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  crazy-coverage-nvim = buildVimPlugin {
+    pname = "crazy-coverage.nvim";
+    version = "2.4.0";
+    src = fetchFromGitHub {
+      owner = "mr-u0b0dy";
+      repo = "crazy-coverage.nvim";
+      tag = "v2.4.0";
+      hash = "sha256-aYcjcV+Zki07JlWq2NtQhOZqVSdIR9EplUOlwG4XgO0=";
+    };
+    meta.homepage = "https://github.com/mr-u0b0dy/crazy-coverage.nvim/";
+    meta.license = getLicenseFromSpdxId "Apache-2.0";
+    meta.hydraPlatforms = [ ];
+  };
+
   csapprox = buildVimPlugin {
     pname = "csapprox";
     version = "4.00-unstable-2013-07-27";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e83c3876ee90..d29f7e923def 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -309,6 +309,7 @@ https://github.com/agda/cornelis/,,
 https://github.com/lfilho/cosco.vim/,,
 https://github.com/nixprime/cpsm/,,
 https://github.com/saecki/crates.nvim/,,
+https://github.com/mr-u0b0dy/crazy-coverage.nvim/,,
 https://github.com/godlygeek/csapprox/,,
 https://github.com/Decodetalkers/csharpls-extended-lsp.nvim/,,
 https://github.com/davidmh/cspell.nvim/,,
