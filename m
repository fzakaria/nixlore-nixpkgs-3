From: "arduinohatesme" <awmcmillan128@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.plugman-nvim: init at 0-unstable-2027-01-01
Date: Fri, 01 Jan 2027 11:42:58 +0000
Message-ID: <610114.patch.6635b078c285@nixpkgs.nixlore.dev>
In-Reply-To: <610114@nixpkgs.nixlore.dev>
References: <610114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610114/commits/6635b078c2858b296f7bf3252b5fe05661cc0c33
X-GitHub-Login: arduinohatesme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 34d07e0ff301..1c440488d275 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15316,6 +15316,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  plugman-nvim = buildVimPlugin {
+    pname = "plugman.nvim";
+    version = "0-unstable-2027-01-01";
+    src = fetchgit {
+      url = "https://codeberg.org/arduinohatesme/plugman.nvim";
+      rev = "ed1fea5c1622abc530e715e9e4c1d090d70e74c7";
+      hash = "sha256-MFK06RlUnaov7OJBQeHieYB4iAqnbtOGNuzdgMOkDxw=";
+    };
+    meta.homepage = "https://codeberg.org/arduinohatesme/plugman.nvim";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   poimandres-nvim = buildVimPlugin {
     pname = "poimandres.nvim";
     version = "0.6.0-unstable-2024-10-19";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 72c54b18bea9..15d1c458e67e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1093,6 +1093,7 @@ https://github.com/motus/pig.vim/,,
 https://github.com/weirongxu/plantuml-previewer.vim/,,
 https://github.com/aklt/plantuml-syntax/,,
 https://github.com/goropikari/plantuml.nvim/,,
+https://codeberg.org/arduinohatesme/plugman.nvim,,
 https://github.com/olivercederborg/poimandres.nvim/,,
 https://github.com/epwalsh/pomo.nvim/,,
 https://github.com/dleonard0/pony-vim-syntax/,,
