From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] vimPlugins.nvchad-ui: skip nvchad.au in the require check
Date: Mon, 14 Dec 2026 17:15:53 +0000
Message-ID: <602402.patch.152e8235df97@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/152e8235df97c2eeeda8e59a79951aa3a86a008a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BufWritePost autocmd takes its patterns from the user’s Lua config
files. In the empty check environment Neovim rejects the empty list:

    nvchad/au.lua:35: No non-empty patterns specified
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index b2b44697fa5a..a277f9ca3aa8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3258,6 +3258,7 @@ assertNoAdditions {
       "nvchad.cheatsheet.grid"
       "nvchad.cheatsheet.simple"
       "nvchad.blink.config"
+      "nvchad.au"
       # Circular dependency with base46
       "nvchad.utils"
       "nvchad.themes.api"
