From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vimPlugins.taglist-vim: fix build
Date: Mon, 24 Dec 2018 12:26:52 +0000
Message-ID: <52767.patch.58b4351b38b3@nixpkgs.nixlore.dev>
In-Reply-To: <52767@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767/commits/58b4351b38b35a5adb86c7ef91fe8bf431ca4c9b
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override actually broke the build, no idea why it was added
originally. The build works fine without it.
---
 pkgs/misc/vim-plugins/overrides.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index a35e7aaf4641..307681111ac2 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -167,15 +167,6 @@ self: super: {
     dependencies = with super; [ ultisnips ];
   });
 
-  taglist-vim = super.taglist-vim.overrideAttrs(old: {
-    setSourceRoot = ''
-      export sourceRoot=taglist
-      mkdir taglist
-      mv doc taglist
-      mv plugin taglist
-    '';
-  });
-
   vimshell-vim = super.vimshell-vim.overrideAttrs(old: {
     dependencies = with super; [ vimproc-vim ];
   });
