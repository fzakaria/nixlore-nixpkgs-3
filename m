From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.NotebookNavigator-nvim: fix deprecated hydra.nvim hint.border option
Date: Fri, 01 Jan 2027 22:04:47 +0000
Message-ID: <610317.patch.3482ee20c512@nixpkgs.nixlore.dev>
In-Reply-To: <610317@nixpkgs.nixlore.dev>
References: <610317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610317/commits/3482ee20c51240b9e4a15620cc45274178f8bca1
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.hydra-nvim` packages `nvimtools/hydra.nvim`, which deprecated
`hint.border` in favor of `hint.float_opts.border` and emits a startup
warning whenever `activate_hydra_keys` is configured.

Upstream is inactive since May 2024 and has an open PR for this fix:
https://github.com/GCBallesteros/NotebookNavigator.nvim/pull/63
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index cd06b22ef377..f3f6fe5e9055 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3202,6 +3202,15 @@ assertNoAdditions {
   };
 
   NotebookNavigator-nvim = super.NotebookNavigator-nvim.overrideAttrs (old: {
+    # `hint.border` was deprecated in nvimtools/hydra.nvim (packaged as
+    # `vimPlugins.hydra-nvim`) in favor of `hint.float_opts.border`, causing a
+    # deprecation warning on every startup when `activate_hydra_keys` is set.
+    # Upstream is inactive and has an open PR for this:
+    # https://github.com/GCBallesteros/NotebookNavigator.nvim/pull/63
+    postPatch = ''
+      substituteInPlace lua/notebook-navigator/init.lua \
+        --replace-fail 'hint = { border = "rounded" }' 'hint = { float_opts = { border = "rounded" } }'
+    '';
     meta = old.meta // {
       license = lib.licenses.mit;
     };
