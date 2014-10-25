From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vim: add pathogen as a plugin loader
Date: Sat, 25 Oct 2014 20:22:16 +0000
Message-ID: <4665.patch.0116e2fca5db@nixpkgs.nixlore.dev>
In-Reply-To: <4665@nixpkgs.nixlore.dev>
References: <4665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4665/commits/0116e2fca5dbc3d73121d3a161a83e06e4ef0f8e
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that not all plugins were added properly.
Surely we can fix the adding, but we can always get new bugs.
It's not rational to reinvent something.
Pathogen is a tool that we want.
It just simply add a plugin to a vim's runtime.
It's license is the same as vim has.
So now all the plugins are added properly and easily.
---
 pkgs/applications/editors/vim/configurable.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 710ceb7d31f1..9842b5d08489 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -6,22 +6,19 @@ args@{pkgs, source ? "default", ...}: with args;
 let inherit (args.composableDerivation) composableDerivation edf;
   nixosRuntimepath = pkgs.writeText "nixos-vimrc" ''
     set nocompatible
-    syntax on
 
     function! NixosPluginPath()
-      let seen = {}
+      set rtp+=${pkgs.vimPlugins.pathogen}/share/vim-plugins/pathogen-git
       for p in reverse(split($NIX_PROFILES))
-        for d in split(glob(p . '/share/vim-plugins/*'))
-          let pluginname = substitute(d, ".*/", "", "")
-          if !has_key(seen, pluginname)
-            exec 'set runtimepath^='.d
-            let seen[pluginname] = 1
-          endif
-        endfor
+        let toAdd = p.'/share/vim-plugins/{}'
+        execute pathogen#infect(toAdd)
       endfor
+      set rtp-=${pkgs.vimPlugins.pathogen}/share/vim-plugins/pathogen-git
     endfunction
 
     execute NixosPluginPath()
+    syntax on
+    filetype plugin indent on
 
     if filereadable("/etc/vimrc")
       source /etc/vimrc
@@ -29,6 +26,7 @@ let inherit (args.composableDerivation) composableDerivation edf;
       source /etc/vim/vimrc
     endif
   '';
+
 in
 composableDerivation {
   # use gccApple to compile on darwin
