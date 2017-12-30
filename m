From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vim-plugins: don't override default phases
Date: Sat, 30 Dec 2017 14:57:28 +0000
Message-ID: <33203.patch.6b9b057c5867@nixpkgs.nixlore.dev>
In-Reply-To: <33203@nixpkgs.nixlore.dev>
References: <33203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33203/commits/6b9b057c5867858ba7446d933d0985fa4002100f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buildPhase is still disabled by default unless it's customized.
---
 pkgs/misc/vim-plugins/vim-utils.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 23749fd4ce60..9c07df1ddc77 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -373,28 +373,21 @@ rec {
   }
   '';
 
-  addRtp = path: attrs: derivation:
-    derivation // { rtp = "${derivation}/${path}"; } // {
+  addRtp = path: attrs: drv:
+    drv // { rtp = "${drv}/${path}"; } // {
       overrideAttrs = f: buildVimPlugin (attrs // f attrs);
     };
 
-  buildVimPlugin = a@{
-    name,
+  buildVimPlugin = attrs@{
+    name, addonInfo ? null,
     namePrefix ? "vimplugin-",
-    src,
-    unpackPhase ? "",
-    configurePhase ? "",
-    buildPhase ? "",
-    preInstall ? "",
-    postInstall ? "",
     path ? (builtins.parseDrvName name).name,
-    addonInfo ? null,
+    dontBuild ? !(attrs ? "buildPhase" || attrs ? "preBuild" || attrs ? "postBuild"),
     ...
   }:
-    addRtp "${rtpPath}/${path}" a (stdenv.mkDerivation (a // {
+    addRtp "${rtpPath}/${path}" attrs (stdenv.mkDerivation (attrs // {
       name = namePrefix + name;
-
-      inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
+      inherit addonInfo dontBuild;
 
       installPhase = ''
         runHook preInstall
@@ -412,12 +405,9 @@ rec {
       '';
     }));
 
-  vim_with_vim2nix = vim_configurable.customize { name = "vim"; vimrcConfig.vam.pluginDictionaries = [ "vim-addon-vim2nix" ]; };
+  buildVimPluginFrom2Nix = buildVimPlugin;
 
-  buildVimPluginFrom2Nix = a: buildVimPlugin ({
-    buildPhase = ":";
-    configurePhase =":";
-  } // a);
+  vim_with_vim2nix = vim_configurable.customize { name = "vim"; vimrcConfig.vam.pluginDictionaries = [ "vim-addon-vim2nix" ]; };
 
   requiredPlugins = {
     givenKnownPlugins ? null,
