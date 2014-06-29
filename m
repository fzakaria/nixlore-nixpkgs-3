From: "Paul Colomiets" <paul@colomiets.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vim: Implement sourcing /etc/vimrc and /etc/vim/vimrc
Date: Sun, 29 Jun 2014 00:26:23 +0000
Message-ID: <3122.patch.a971a73317d5@nixpkgs.nixlore.dev>
In-Reply-To: <3122@nixpkgs.nixlore.dev>
References: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122/commits/a971a73317d5419c7277893d820636e320b33962
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/configurable.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 9807c1211c9c..ec26a1db4928 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -4,7 +4,7 @@ args@{pkgs, source ? "default", ...}: with args;
 
 
 let inherit (args.composableDerivation) composableDerivation edf;
-  nixosRuntimepath = pkgs.writeText "runtimepath.vim" ''
+  nixosRuntimepath = pkgs.writeText "nixos-vimrc" ''
     function! NixosPluginPath()
       let seen = {}
       for p in reverse(split($NIX_PROFILES))
@@ -19,6 +19,12 @@ let inherit (args.composableDerivation) composableDerivation edf;
     endfunction
 
     execute NixosPluginPath()
+
+    if filereadable("/etc/vimrc")
+      source /etc/vimrc
+    elseif filereadable("/etc/vim/vimrc")
+      source /etc/vim/vimrc
+    endif
   '';
 in
 composableDerivation {
