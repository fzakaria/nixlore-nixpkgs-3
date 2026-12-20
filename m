From: "Kevin Elledge" <kevin.elledge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nightfox-nvim: skip Vim polyfill module in require check
Date: Sun, 20 Dec 2026 18:58:14 +0000
Message-ID: <605167.patch.bbbdb85aaf1d@nixpkgs.nixlore.dev>
In-Reply-To: <605167@nixpkgs.nixlore.dev>
References: <605167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605167/commits/bbbdb85aaf1d6d969ec46de7e7da4b0f04312d21
X-GitHub-Login: kelledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c29e60b9836e..7b6703c5a002 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3169,6 +3169,13 @@ assertNoAdditions {
     };
   });
 
+  nightfox-nvim = super.nightfox-nvim.overrideAttrs {
+    nvimSkipModules = [
+      # Polyfill for Vim; replaces vim.log and breaks neovim's own runtime when required
+      "nightfox.lib.vim.init"
+    ];
+  };
+
   nlsp-settings-nvim = super.nlsp-settings-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
   };
