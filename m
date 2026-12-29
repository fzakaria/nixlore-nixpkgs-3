From: "arduinohatesme" <awmcmillan128@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.select-undo-nvim: init at 0-unstable-2026-07-05
Date: Tue, 29 Dec 2026 22:50:07 +0000
Message-ID: <609184.patch.63c3c173a35e@nixpkgs.nixlore.dev>
In-Reply-To: <609184@nixpkgs.nixlore.dev>
References: <609184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609184/commits/63c3c173a35eaf782e295f47f44af7a8bc3d1787
X-GitHub-Login: arduinohatesme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SunnyTamang/select-undo.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2a589aa9c305..c7ce75c5a4b2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16409,6 +16409,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  select-undo-nvim = buildVimPlugin {
+    pname = "select-undo.nvim";
+    version = "0-unstable-2026-07-05";
+    src = fetchFromGitHub {
+      owner = "SunnyTamang";
+      repo = "select-undo.nvim";
+      rev = "d3e9658f8dbcbf67267f5d07505917543beac376";
+      hash = "sha256-mzSEyYEg4UQ8UCW4dAGooSlB9sSKS9PLu4gGJQZPV5E=";
+    };
+    meta.homepage = "https://github.com/SunnyTamang/select-undo.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   self = buildVimPlugin {
     pname = "self";
     version = "0-unstable-2014-05-28";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 2378c19dcfe9..09f79f7f04f7 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1171,6 +1171,7 @@ https://github.com/cakebaker/scss-syntax.vim/,,
 https://github.com/mahyarmirrashed/search-and-replace.nvim/,,
 https://github.com/VonHeikemen/searchbox.nvim/,,
 https://github.com/RobertAudi/securemodelines/,,
+https://github.com/SunnyTamang/select-undo.nvim/,,
 https://github.com/megaannum/self/,,
 https://github.com/jaxbot/semantic-highlight.vim/,,
 https://github.com/numirias/semshi/,,
