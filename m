From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixes from my main branch
Date: Tue, 12 Feb 2019 11:21:52 +0000
Message-ID: <55635.patch.d9b91521a417@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635/commits/d9b91521a41753bd7e9e7eb3806e0e230abaec44
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/module.nix | 178 +++++++++++---------
 pkgs/top-level/all-packages.nix             |  20 +++
 2 files changed, 121 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
index 70b6e08bc22e..5d3c0fb1928e 100644
--- a/pkgs/applications/editors/neovim/module.nix
+++ b/pkgs/applications/editors/neovim/module.nix
@@ -3,6 +3,69 @@ nodePackages, bundlerEnv, ruby, ... }:
 
 with lib;
 let
+  /* for compatibility with passing extraPythonPackages as a list; added 2018-07-11 */
+  compatFun = funOrList: (if builtins.isList funOrList then
+    (_: lib.warn "passing a list as extraPythonPackages to the neovim wrapper is deprecated, pass a function as to python.withPackages instead" funOrList)
+    else funOrList);
+
+  buildHaskellEnv = locs: defs: haskellPackages.ghcWithPackages(ps: [ ps.nvim-hs ps.nvim-hs-ghcid]);
+
+  buildRubyEnv = locs: defs:
+    bundlerEnv {
+      name = "neovim-ruby-env";
+      gemdir = ./ruby_provider;
+      postBuild = ''
+        ln -sf ${ruby}/bin/* $out/bin
+      '';
+    };
+
+  vimRC = vimUtils.vimrcContent (config.configure // {
+    inherit (config) customRC;
+  });
+
+  buildPython3Env = let
+      pluginPython3Packages = getDeps "python3Dependencies" (requiredPlugins config);
+    in
+      locs: defs:
+      python3Packages.python.withPackages (ps:
+              [ ps.pynvim ]
+              ++ (config.extraPython3Packages ps)
+              ++ (concatMap (f: f ps) pluginPython3Packages)
+              );
+
+    createPythonEnv = let
+      pluginPythonPackages = getDeps "pythonDependencies" (requiredPlugins config);
+    in
+      locs: defs:
+        pythonPackages.python.withPackages(ps:
+          [ ps.pynvim ]
+          ++ (config.extraPythonPackages ps)
+          ++ (concatMap (f: f ps) pluginPythonPackages)
+          );
+
+
+  generatedNeovimRC = locs: defs:
+        (concatStringsSep "\n" (getValues defs)) +
+    ''
+      ${if config.withNodeJs then "let g:node_host_prog='${nodePackages.neovim}/bin/neovim-node-host'" else "let g:loaded_node_provider=1"}
+      ${if config.withPython then "let g:python_host_prog='${config.pythonEnv}/bin/python'" else "let g:loaded_python_provider=1"}
+      ${if config.withPython3 then "let g:python3_host_prog='${config.python3Env}/bin/python'" else "let g:loaded_python3_provider=1"}
+      ${if config.withRuby then "let g:ruby_host_prog='${config.rubyEnv}/bin/ruby'" else "let g:loaded_ruby_provider=1"}
+      ${if config.withHaskell then "let g:haskell_host_prog='${config.haskellEnv}/bin/ghc'" else "let g:loaded_haskell_provider=1"}
+    ''
+    + optionalString config.withHaskell ''
+      " start haskell host if required  {{{
+      if has('nvim')
+        function! s:RequireHaskellHost(name)
+            return jobstart([ '${config.haskellEnv}/bin/nvim-hs', a:name.name], {'rpc': v:true, 'cwd': stdpath('config') })
+        endfunction
+      call remote#host#Register('haskell', "*.l\?hs", function('s:RequireHaskellHost'))
+      endif
+    "}}}
+    ''
+    # config. ?
+    + vimRC
+    ;
 
   extraPythonPackageType = mkOptionType {
     name = "extra-python-packages";
@@ -18,7 +81,7 @@ let
     description = "python3 packages in python.withPackages format";
     check = with types; (x: if isFunction x
       then isList (x pkgs.python3Packages)
-      else false);
+      else true);
     # merge = mergeOneOption;
     # this should work ??? why
     # merge = mergeDefaultOption;
@@ -37,6 +100,8 @@ let
       # x: foldr (a: b: ( debug.traceVal(a x)) ++ ( debug.traceVal ( b x ))) lib.id (getValues defs);
   };
 
+  # original is
+  # requiredPlugins = vimUtils.requiredPlugins configure;
   requiredPlugins = config: vimUtils.requiredPlugins (config.configure // {
     inherit (config) customRC;
   })
@@ -49,14 +114,6 @@ in
 
   options = {
 
-    updateRemotePlugins = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Wether to update the neovim manifest for remote plugins (<command>:UpdateRemotePlugins</command>).
-      '';
-    };
-
     viAlias = mkOption {
       type = types.bool;
       default = false;
@@ -73,7 +130,6 @@ in
       '';
     };
 
-
     # kept to make the transition smoother
     configure = mkOption {
       type = types.attrs;
@@ -125,7 +181,7 @@ in
     };
 
     haskellEnv = mkOption {
-      type = types.package;
+      type = types.package // { merge = buildHaskellEnv; };
       readOnly = true;
       description = ''
         Python 3 environment. Set to <literal>true</literal> to
@@ -134,25 +190,26 @@ in
     };
 
     rubyEnv = mkOption {
-      type = types.package;
-      # readOnly = true;
-      # merge = mergeEqualOption;
+      type = types.nullOr types.package // { merge = buildRubyEnv; };
+      default = null;
       description = ''
         Read-only Ruby environment.
       '';
     };
 
+    # provide a good default
     python3Env = mkOption {
-      type = types.package;
-      readOnly = true;
+      type = types.nullOr types.package // { merge = buildPython3Env; };
+      default = null;
       description = ''
         Read only Python 3 environment.
       '';
     };
 
     pythonEnv = mkOption {
-      type = types.package;
-      readOnly = true;
+      type = types.nullOr types.package // { merge = createPythonEnv; };
+      # readOnly = true;
+      default = null;
       description = ''
         Read only Python 2 environment.
       '';
@@ -177,18 +234,22 @@ in
       '';
     };
 
-    vimRC = mkOption {
-      readOnly = true;
-      type = types.lines;
-      description = ''
-        The content of the vimrc generated from the other parameters.
-      '';
-    };
+    # vimRC = mkOption {
+    #   # readOnly = true;
+    #   type = types.lines;
+    #   default = "";
+    #   description = ''
+    #     The content of the vimrc generated from the other parameters.
+    #   '';
+    # };
 
     # alias it to init.file
     neovimRC = mkOption {
-      readOnly = true;
-      type = types.lines;
+      # readOnly = true;
+      # check = x: true;
+      # why is it called twice ?
+      type = types.lines // { merge = builtins.trace "gen" generatedNeovimRC; };
+      default = "";
       description = ''
         The content of the init.vim generated from the other parameters.
       '';
@@ -207,6 +268,7 @@ in
       type = with types; extraPython3PackageType;
       default = (_: []);
       defaultText = "ps: []";
+      apply = compatFun;
       example = literalExample "(ps: with ps; [ python-language-server ])";
       description = ''
         A function in python.withPackages format, which returns a
@@ -227,59 +289,21 @@ in
   };
 
   config = {
-    python3Env = let
-      pluginPython3Packages = getDeps "python3Dependencies" (requiredPlugins config);
-    in
-      python3Packages.python.withPackages (ps:
-      # debug.traceValSeq
-      # debug.traceValSeq
-      [ ps.pynvim ]
-              ++  (config.extraPython3Packages ps)
-              ++ (concatMap (f: f ps) pluginPython3Packages)
-              );
+    # python3Env = let
+    #   pluginPython3Packages = getDeps "python3Dependencies" (requiredPlugins config);
+    # in
+    #   python3Packages.python.withPackages (ps:
+    #           [ ps.pynvim ]
+    #           ++ (config.extraPython3Packages ps)
+    #           # ++ debug.traceVal (config.extraPython3Packages ps)
+    #           ++ (concatMap (f: f ps) pluginPython3Packages)
+    #           );
 
-    rubyEnv = bundlerEnv {
-      name = "neovim-ruby-env";
-      gemdir = ./ruby_provider;
-      postBuild = ''
-        ln -sf ${ruby}/bin/* $out/bin
-      '';
-    };
 
-    pythonEnv = let
-      pluginPythonPackages = getDeps "pythonDependencies" (requiredPlugins config);
-    in
-      pythonPackages.python.withPackages(ps:
-          [ ps.pynvim ]
-          ++ (config.extraPythonPackages ps)
-          ++ (concatMap (f: f ps) pluginPythonPackages)
-          );
-
-    haskellEnv = haskellPackages.ghcWithPackages(ps: [ ps.nvim-hs ps.nvim-hs-ghcid]);
+    # haskellEnv = haskellPackages.ghcWithPackages(ps: [ ps.nvim-hs ps.nvim-hs-ghcid]);
 
-    neovimRC = ''
-      ${if config.withNodeJs then "let g:node_host_prog='${nodePackages.neovim}/bin/neovim-node-host'" else "let g:loaded_node_provider=1"}
-      ${if config.withPython then "let g:python_host_prog='${config.pythonEnv}/bin/python'" else "let g:loaded_python_provider=1"}
-      ${if config.withPython3 then "let g:python3_host_prog='${config.python3Env}/bin/python'" else "let g:loaded_python3_provider=1"}
-      ${if config.withRuby then "let g:ruby_host_prog='${config.rubyEnv}/bin/nvim-ruby'" else "let g:loaded_ruby_provider=1"}
-      ${if config.withHaskell then "let g:haskell_host_prog='${config.haskellEnv}/bin/ghc'" else "let g:loaded_haskell_provider=1"}
-    ''
-    + optionalString config.withHaskell ''
-      " start haskell host if required  {{{
-      if has('nvim')
-        function! s:RequireHaskellHost(name)
-            return jobstart([ '${config.haskellEnv}/bin/nvim-hs', a:name.name], {'rpc': v:true, 'cwd': stdpath('config') })
-        endfunction
-      call remote#host#Register('haskell', "*.l\?hs", function('s:RequireHaskellHost'))
-      endif
-    "}}}
-    ''
-    + config.vimRC
-    ;
+    # neovimRC = generatedNeovimRC;
 
-    vimRC = vimUtils.vimrcContent (config.configure // {
-      inherit (config) customRC;
-    });
-    };
+  };
 }
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 598c07f93ad0..0ed3089acf89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19852,6 +19852,26 @@ in
 
   vimpc = callPackage ../applications/audio/vimpc { };
 
+
+  neovimConfig = structuredConfigure:
+    let
+      module = import ../applications/editors/neovim/module.nix;
+      # Generate init.vim configuration
+      cfg =  (lib.evalModules {
+        specialArgs = {
+          inherit vimUtils python3Packages bundlerEnv ruby pythonPackages haskellPackages;
+          inherit nodePackages;
+        };
+        modules = [
+          module
+          { customRC = structuredConfigure.configure.customRC or "";}
+          structuredConfigure
+        ];
+      });
+    in
+      cfg.config;
+
+
   wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
 
   neovim-unwrapped = callPackage ../applications/editors/neovim {
