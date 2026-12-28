From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.markdown-plus-nvim: init at 2.3.0-1
Date: Mon, 28 Dec 2026 13:35:54 +0000
Message-ID: <608491.patch.8ff2cc2500ca@nixpkgs.nixlore.dev>
In-Reply-To: <608491@nixpkgs.nixlore.dev>
References: <608491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608491/commits/8ff2cc2500ca34c6545e8d7781a85533aefa6bf1
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../editors/vim/plugins/luaPackagePlugins.nix |  1 +
 .../lua-modules/generated-packages.nix        | 43 +++++++++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index a6d91c2a715f..3a65e3e55efc 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -127,6 +127,7 @@ lzextras,,,,,,birdee
 lzn-auto-require,,,,,,mrcjkb
 magick,,,,,5.1,donovanglover
 markdown,,,,,,
+markdown-plus.nvim,,,,,,
 md5,,,,,,
 mediator_lua,,,,,,
 mega.cmdparse,,,,,,
diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 4ec5208f9ef4..c23925647786 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -26,6 +26,7 @@ let
     "lze"
     "lzextras"
     "lzn-auto-require"
+    "markdown-plus-nvim"
     "mega-cmdparse"
     "mega-logging"
     "middleclass"
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8aad3ced7bc4..fe99a4297604 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4753,6 +4753,49 @@ final: prev: {
     }
   ) { };
 
+  markdown-plus-nvim = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaOlder,
+    }:
+    buildLuarocksPackage {
+      pname = "markdown-plus.nvim";
+      version = "2.3.0-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/markdown-plus.nvim-2.3.0-1.rockspec";
+          sha256 = "0fj97kkm0vvdmsma5sbb6x5adnky40cn7sky3hkxldzr69jy2m26";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/YousefHadder/markdown-plus.nvim/archive/v2.3.0.zip";
+        sha256 = "1b3badyj4kikv3j8ivvvn9bfq63fqclrq80259rykjkcs70nhnq0";
+      };
+
+      disabled = luaOlder "5.1";
+
+      meta = {
+        homepage = "https://github.com/YousefHadder/markdown-plus.nvim";
+        license = lib.licenses.mit;
+        description = "Modern Markdown editing for Neovim";
+        longDescription = ''
+          A comprehensive Neovim plugin that provides modern markdown editing
+          capabilities, implementing features found in popular editors like Typora,
+          Mark Text, and Obsidian.
+          Features:
+          - Smart list management with auto-continuation and renumbering
+          - Text formatting (bold, italic, strikethrough, inline code)
+          - Header navigation and promotion/demotion
+          - Table of contents generation with GitHub-compatible slugs
+          - Link management and reference-style conversion
+          - Full <Plug> mapping support for customization
+          - vim.g configuration support for Vimscript compatibility
+          - Works with any filetype, not just markdown'';
+      };
+    }
+  ) { };
+
   md5 = callPackage (
     {
       buildLuarocksPackage,
