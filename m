From: "Brett Lyons" <blyons@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "vimPlugins.notational-fzf-vim: Fix missing runtime deps"
Date: Tue, 25 Feb 2020 20:56:30 +0000
Message-ID: <81054.patch.d605ce73e735@nixpkgs.nixlore.dev>
In-Reply-To: <81054@nixpkgs.nixlore.dev>
References: <81054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81054/commits/d605ce73e735d24597252cc2657a7aa2adc4e80a
X-GitHub-Login: brettlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 976aa974354aa7f05d341a33e7c6854a8410f172.
---
 pkgs/misc/vim-plugins/overrides.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index cecd53ae8201..c115f9b1cd62 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -28,9 +28,6 @@
 
 # vCoolor dependency
 , gnome3
-
-# notational-fzf-vim dependencies
-, ripgrep
 }:
 
 self: super: {
@@ -252,17 +249,6 @@ self: super: {
   ncm2-ultisnips = super.ncm2-ultisnips.overrideAttrs(old: {
     dependencies = with super; [ ultisnips ];
   });
-  
-  notational-fzf-vim = super.notational-fzf-vim.overrideAttrs(old: {
-    dependencies = with self; [ fzf-vim ];
-    patchPhase = ''
-      substituteInPlace plugin/notational_fzf.vim \
-        --replace "'rg'" "'${ripgrep}/bin/rg'" \
-        --replace \
-        "let s:python_executable = executable('pypy3') ? 'pypy3' : 'python3'" \
-        "let s:python_executable = '${python3}/bin/python3'"
-    '';
-  });
 
   fzf-vim = super.fzf-vim.overrideAttrs(old: {
     dependencies = [ self.fzfWrapper ];
