From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/45] vimPlugins.vim-slime-cells: fix sort order in overrides.nix
Date: Sat, 08 Aug 2026 19:58:52 +0000
Message-ID: <550583.patch.559ca1d49a91@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/559ca1d49a91df7e3781bb34eced09786ca0c2d9
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9a6a69e52665..9d921f54ccba 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5710,16 +5710,16 @@ assertNoAdditions {
     };
   });
 
-  vim-slime-cells = super.vim-slime-cells.overrideAttrs {
-    dependencies = [ self.vim-slime ];
-  };
-
   vim-sleuth = super.vim-sleuth.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
     };
   });
 
+  vim-slime-cells = super.vim-slime-cells.overrideAttrs {
+    dependencies = [ self.vim-slime ];
+  };
+
   vim-smalls = super.vim-smalls.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.cc-by-30;
