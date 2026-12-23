From: "AnkurAlpha" <comp2ankur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.fimloom-nvim: fix formatting
Date: Wed, 23 Dec 2026 19:42:57 +0000
Message-ID: <606594.patch.5f21c250684d@nixpkgs.nixlore.dev>
In-Reply-To: <606594@nixpkgs.nixlore.dev>
References: <606594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606594/commits/5f21c250684d34d377bd03e19353e205a01b7e4c
X-GitHub-Login: AnkurAlpha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e516d2b4b825..aa39b5c3dedd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1511,6 +1511,14 @@ assertNoAdditions {
     };
   });
 
+  fimloom-nvim = super.fimloom-nvim.overrideAttrs (old: {
+    runtimeDeps = [ curl ];
+    nvimRequireCheck = "fimloom";
+    meta = old.meta // {
+      maintainers = [ lib.maintainers.AnkurAlpha ];
+    };
+  });
+
   flash-nvim = super.flash-nvim.overrideAttrs {
     # Docs require lazyvim
     # dependencies = with self; [ lazy-nvim ];
@@ -1626,14 +1634,6 @@ assertNoAdditions {
     dependencies = [ self.plenary-nvim ];
   };
 
-  fimloom-nvim = super.fimloom-nvim.overrideAttrs (old: {
-    runtimeDeps = [ curl ];
-    nvimRequireCheck = "fimloom";
-    meta = old.meta // {
-      maintainers = [ lib.maintainers.AnkurAlpha ];
-    };
-  });
-
   fzf-lua = super.fzf-lua.overrideAttrs {
     runtimeDeps = [ fzf ];
     nvimSkipModules = [
