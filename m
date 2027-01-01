From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimUtils.makeCustomizable: Replace hardcoded "vim"s with vim.meta.mainProgram
Date: Fri, 01 Jan 2027 21:52:54 +0000
Message-ID: <610316.patch.88af7f9fab38@nixpkgs.nixlore.dev>
In-Reply-To: <610316@nixpkgs.nixlore.dev>
References: <610316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610316/commits/88af7f9fab3808ed66795b5631e84c31733f5181
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow a vim fork that doesn't use "vim" in its binary names to use this mechanism.
---
 .../editors/vim/plugins/utils/vim-utils.nix   | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 76f8aeda83cb..54c6a42c2297 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -340,15 +340,15 @@ rec {
       customize =
         {
           # The name of the derivation.
-          name ? "vim",
+          name ? vim.meta.mainProgram,
           # A shell word used to specify the names of the customized executables.
           # The shell variable $exe can be used to refer to the wrapped executable's name.
           # Examples: "my-$exe", "$exe-with-plugins", "\${exe/vim/v1m}"
           executableName ?
-            if lib.hasInfix "vim" name then
-              lib.replaceStrings [ "vim" ] [ "$exe" ] name
+            if lib.hasInfix vim.meta.mainProgram name then
+              lib.replaceStrings [ vim.meta.mainProgram ] [ "$exe" ] name
             else
-              "\${exe/vim/${lib.escapeShellArg name}}",
+              "\${exe/${vim.meta.mainProgram}/${lib.escapeShellArg name}}",
           # A custom vimrc configuration, treated as an argument to vimrcContent (see the documentation in this file).
           vimrcConfig ? null,
           # A custom vimrc file.
@@ -358,7 +358,7 @@ rec {
           # If set to true, return the *vim wrappers only.
           # If set to false, overlay the wrappers on top of the original vim derivation.
           # This ensures that things like man pages and .desktop files are available.
-          standalone ? name != "vim" && wrapManual != true,
+          standalone ? name != vim.meta.mainProgram && wrapManual != true,
 
           # deprecated arguments (TODO: remove eventually)
           wrapManual ? null,
@@ -368,18 +368,18 @@ rec {
         }:
         lib.warnIf (wrapManual != null)
           ''
-            vim.customize: wrapManual is deprecated: the manual is now included by default if `name == "vim"`.
+            vim.customize: wrapManual is deprecated: the manual is now included by default if `name == "${vim.meta.mainProgram}"`.
             ${
-              if wrapManual == true && name != "vim" then
+              if wrapManual == true && name != vim.meta.mainProgram then
                 "Set `standalone = false` to include the manual."
               else
                 lib.optionalString (
-                  wrapManual == false && name == "vim"
+                  wrapManual == false && name == vim.meta.mainProgram
                 ) "Set `standalone = true` to get the *vim wrappers only."
             }''
           lib.warnIf
           (wrapGui != null)
-          "vim.customize: wrapGui is deprecated: gvim is now automatically included if present"
+          "vim.customize: wrapGui is deprecated: g${vim.meta.mainProgram} is now automatically included if present"
           lib.throwIfNot
           (vimExecutableName == null && gvimExecutableName == null)
           "vim.customize: (g)vimExecutableName is deprecated: use executableName instead (see source code for examples)"
@@ -398,7 +398,10 @@ rec {
 
                 mkdir -p "$out/bin"
                 for exe in ${
-                  if standalone then "{,g,r,rg,e}vim {,g}vimdiff vi" else "{,g,r,rg,e}{vim,view} {,g}vimdiff ex vi"
+                  if standalone then
+                    "{,g,r,rg,e}${vim.meta.mainProgram} {,g}${vim.meta.mainProgram}diff vi"
+                  else
+                    "{,g,r,rg,e}{${vim.meta.mainProgram},view} {,g}${vim.meta.mainProgram}diff ex vi"
                 }; do
                   if [[ -e ${vim}/bin/$exe ]]; then
                     dest="$out/bin/${executableName}"
