From: "arduinohatesme" <awmcmillan128@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.quickshell-completions-nvim: init at 0-unstable-2026-04-11
Date: Wed, 30 Dec 2026 18:23:30 +0000
Message-ID: <609522.patch.5a426dbffe4c@nixpkgs.nixlore.dev>
In-Reply-To: <609522@nixpkgs.nixlore.dev>
References: <609522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609522/commits/5a426dbffe4c1124c45c67afecbbdb6a8f7742e5
X-GitHub-Login: arduinohatesme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cushycush/quickshell-completions.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c7ce75c5a4b2..c17b50524e9b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15738,6 +15738,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  quickshell-completions-nvim = buildVimPlugin {
+    pname = "quickshell-completions.nvim";
+    version = "0-unstable-2026-04-11";
+    src = fetchFromGitHub {
+      owner = "cushycush";
+      repo = "quickshell-completions.nvim";
+      rev = "24d33e3e5ece794615708759f83fb2d612de6e05";
+      hash = "sha256-FjmXjRBLX/2+WiBMB7tYGppGFMjF8KCAdagdmW6FKlI=";
+    };
+    meta.homepage = "https://github.com/cushycush/quickshell-completions.nvim/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   rainbow = buildVimPlugin {
     pname = "rainbow";
     version = "3.3.1-unstable-2024-07-27";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 09f79f7f04f7..aa1b9ba0deee 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1123,6 +1123,7 @@ https://github.com/stevearc/quicker.nvim/,,
 https://github.com/stefandtw/quickfix-reflector.vim/,,
 https://github.com/dannyob/quickfixstatus/,,
 https://github.com/jbyuki/quickmath.nvim/,,
+https://github.com/cushycush/quickshell-completions.nvim/,,
 https://github.com/luochen1990/rainbow/,,
 https://gitlab.com/HiPhish/rainbow-delimiters.nvim,,
 https://github.com/mechatroner/rainbow_csv/,,
