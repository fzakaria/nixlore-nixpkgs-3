From: "Abreu" <abreu@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.sshfs-nvim: fix formatting
Date: Mon, 28 Dec 2026 13:32:47 +0000
Message-ID: <608483.patch.5398ef394739@nixpkgs.nixlore.dev>
In-Reply-To: <608483@nixpkgs.nixlore.dev>
References: <608483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608483/commits/5398ef3947393954b3d0ddf094a150ed0a615967
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the overrides.nix entry into its alphabetical slot (sqlite-lua →
sshfs-nvim → starrynight); it sat before sqlite-lua, which failed
the PR Lint/treefmt gate.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c6358784376c..e91cfa9b57c8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4293,10 +4293,6 @@ assertNoAdditions {
     nvimSkipModules = [ "spaceman.adapters.telescope" ];
   };
 
-  sshfs-nvim = super.sshfs-nvim.overrideAttrs {
-    runtimeDeps = [ sshfs-fuse ];
-  };
-
   sqlite-lua = super.sqlite-lua.overrideAttrs (
     old:
     let
@@ -4321,6 +4317,10 @@ assertNoAdditions {
     }
   );
 
+  sshfs-nvim = super.sshfs-nvim.overrideAttrs {
+    runtimeDeps = [ sshfs-fuse ];
+  };
+
   starrynight = super.starrynight.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
