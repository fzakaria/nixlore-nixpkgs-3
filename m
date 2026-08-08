From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/86] vimPlugins.vim-slime-cells: fix sort order in overrides.nix
Date: Sat, 08 Aug 2026 19:58:38 +0000
Message-ID: <550583.patch.f60e8e9de569@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/f60e8e9de569a8829c88a7c91bde093729502f82
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e1a2ae1cc0d1..b13a3acd60fc 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5695,16 +5695,16 @@ assertNoAdditions {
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
