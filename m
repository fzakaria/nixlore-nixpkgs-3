From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] neovim: add standalone module to configure it
Date: Tue, 12 Feb 2019 11:21:49 +0000
Message-ID: <55635.patch.ff2ed1ad7919@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635/commits/ff2ed1ad7919cc0a6b47b539376211e848722ce8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a module to typecheck parameters passed to build the wrapper.
It allows to generate

It adds the possibility to configure the haskell provider.
It adds a knob to disable generation of the neovim remote plugin manisfest.

Using `-u` to load the generated config breaks vim expectations about setting $MYVIMRC,
detecting and autoloading .nvimrc / .vimrc.
This PR changes the behavior (not backwards compatible) to fix this.
The configuration is not fully declarative anymore as it will also attempt to load the user configuration.
see here for more details https://github.com/NixOS/nixpkgs/issues/55376.
---
 pkgs/applications/editors/neovim/module.nix  | 267 +++++++++++++++++++
 pkgs/applications/editors/neovim/wrapper.nix |  89 +++----
 pkgs/misc/vim-plugins/vim-utils.nix          |   7 +-
 3 files changed, 304 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/applications/editors/neovim/module.nix

diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
new file mode 100644
index 000000000000..37438e3c9b29
--- /dev/null
+++ b/pkgs/applications/editors/neovim/module.nix
@@ -0,0 +1,267 @@
+{ lib, config, vimUtils, haskellPackages, pythonPackages, python3Packages,
+nodePackages, bundlerEnv, ruby, ... }:
+
+with lib;
+let
+
+  extraPythonPackageType = mkOptionType {
+    name = "extra-python-packages";
+    description = "python packages in python.withPackages format";
+    check = with types; (x: if isFunction x
+      then isList (x pkgs.pythonPackages)
+      else false);
+    merge = mergeOneOption;
+  };
+
+  extraPython3PackageType = mkOptionType {
+    name = "extra-python3-packages";
+    description = "python3 packages in python.withPackages format";
+    check = with types; (x: if isFunction x
+      then isList (x pkgs.python3Packages)
+      else false);
+    merge = mergeOneOption;
+  };
+
+  requiredPlugins = config: vimUtils.requiredPlugins (config.configure // {
+    inherit (config) customRC;
+  })
+  ;
+
+  getDeps = attrname: map (plugin: plugin.${attrname} or (_:[]));
+
+in
+{
+
+  options = {
+
+    updateRemotePlugins = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Wether to update the neovim manifest for remote plugins (<command>:UpdateRemotePlugins</command>).
+      '';
+    };
+
+    viAlias = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Symlink `vi` to `nvim` binary.
+      '';
+    };
+
+    vimAlias = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+          Symlink `vim` to `nvim` binary.
+      '';
+    };
+
+
+    # kept to make the transition smoother
+    configure = mkOption {
+      type = types.attrs;
+      default = {};
+      example = literalExample ''
+        configure = {
+            customRC = $''''
+            " here your custom configuration goes!
+            $'''';
+            packages.myVimPackage = with pkgs.vimPlugins; {
+              # loaded on launch
+              start = [ fugitive ];
+              # manually loadable by calling `:packadd $plugin-name`
+              opt = [ ];
+            };
+          };
+      '';
+      description = ''
+        Legacy way of configuring (neo)vim. Still used for plugin manager specific configuration.
+        See <link xlink:href='https://nixos.wiki/wiki/Vim'>the wiki</link>.
+      '';
+    };
+
+    withNodeJs = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable node provider. Set to <literal>true</literal> to
+        use Node plugins.
+      '';
+    };
+
+    withHaskell = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable haskell provider nvim-hs. Set to <literal>true</literal> to
+        use haskell plugins.
+      '';
+    };
+
+    withPython = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Enable Python 2 provider. Set to <literal>true</literal> to
+        use Python 2 plugins.
+      '';
+    };
+
+    haskellEnv = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        Python 3 environment. Set to <literal>true</literal> to
+        use Python 2 plugins.
+      '';
+    };
+
+    rubyEnv = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        Read-only Ruby environment.
+      '';
+    };
+
+    python3Env = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        Read only Python 3 environment.
+      '';
+    };
+
+    pythonEnv = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        Read only Python 2 environment.
+      '';
+    };
+
+    extraPythonPackages = mkOption {
+      type = with types; either extraPythonPackageType (listOf package);
+      default = (_: []);
+      defaultText = "ps: []";
+      example = literalExample "(ps: with ps; [ pandas jedi ])";
+      description = ''
+        A function in python.withPackages format, which returns a
+        list of Python 2 packages required for your plugins to work.
+      '';
+    };
+
+    withRuby = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Enable ruby provider.
+      '';
+    };
+
+    vimRC = mkOption {
+      readOnly = true;
+      type = types.lines;
+      description = ''
+        The content of the vimrc generated from the other parameters.
+      '';
+    };
+
+    # alias it to init.file
+    neovimRC = mkOption {
+      readOnly = true;
+      type = types.lines;
+      description = ''
+        The content of the init.vim generated from the other parameters.
+      '';
+    };
+
+    withPython3 = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Enable Python 3 provider. Set to <literal>true</literal> to
+        use Python 3 plugins.
+      '';
+    };
+
+    extraPython3Packages = mkOption {
+      type = with types; either extraPython3PackageType (listOf package);
+      default = (_: []);
+      defaultText = "ps: []";
+      example = literalExample "(ps: with ps; [ python-language-server ])";
+      description = ''
+        A function in python.withPackages format, which returns a
+        list of Python 3 packages required for your plugins to work.
+      '';
+    };
+
+    customRC = mkOption {
+      type = types.lines;
+      example = literalExample ''
+        set hidden
+      }'';
+      default = "";
+      description = ''
+        Structured kernel configuration.
+      '';
+    };
+  };
+
+  config = {
+    python3Env = let
+      pluginPython3Packages = getDeps "python3Dependencies" (requiredPlugins config);
+    in
+      python3Packages.python.withPackages (ps:
+              [ ps.pynvim ]
+              ++ (config.extraPython3Packages ps)
+              ++ (concatMap (f: f ps) pluginPython3Packages)
+              );
+
+    rubyEnv = bundlerEnv {
+      name = "neovim-ruby-env";
+      gemdir = ./ruby_provider;
+      postBuild = ''
+        ln -sf ${ruby}/bin/* $out/bin
+      '';
+    };
+
+    pythonEnv = let
+      pluginPythonPackages = getDeps "pythonDependencies" (requiredPlugins config);
+    in
+      pythonPackages.python.withPackages(ps:
+          [ ps.pynvim ]
+          ++ (config.extraPythonPackages ps)
+          ++ (concatMap (f: f ps) pluginPythonPackages)
+          );
+
+    haskellEnv = haskellPackages.ghcWithPackages(ps: [ ps.nvim-hs ps.nvim-hs-ghcid]);
+
+    neovimRC = ''
+      ${if config.withNodeJs then "let g:node_host_prog='${nodePackages.neovim}/bin/neovim-node-host'" else "let g:loaded_node_provider=1"}
+      ${if config.withPython then "let g:python_host_prog='${config.pythonEnv.interpreter}'" else "let g:loaded_python_provider=1"}
+      ${if config.withPython3 then "let g:python3_host_prog='${config.python3Env.interpreter}'" else "let g:loaded_python3_provider=1"}
+      ${if config.withRuby then "let g:ruby_host_prog='${config.rubyEnv}/bin/nvim-ruby'" else "let g:loaded_ruby_provider=1"}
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
+    + config.vimRC
+    ;
+
+    vimRC = vimUtils.vimrcContent (config.configure // {
+      inherit (config) customRC;
+    });
+    };
+}
+
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 7d76bc1fd1a0..77c3a3afac5b 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -1,59 +1,39 @@
 { stdenv, lib, makeWrapper
-, vimUtils
+, vimUtils, writeText
 , bundlerEnv, ruby
 , nodejs
 , nodePackages
 , pythonPackages
 , python3Packages
+, haskellPackages
 }:
 with stdenv.lib;
 
 neovim:
 
 let
-  wrapper = {
-      withPython ? true,  extraPythonPackages ? (_: []) /* the function you would have passed to python.withPackages */
-    , withPython3 ? true,  extraPython3Packages ? (_: []) /* the function you would have passed to python.withPackages */
-    , withNodeJs? false
-    , withRuby ? true
-    , vimAlias ? false
-    , viAlias ? false
-    , configure ? {}
-  }:
-  let
-
-  rubyEnv = bundlerEnv {
-    name = "neovim-ruby-env";
-    gemdir = ./ruby_provider;
-    postBuild = ''
-      ln -sf ${ruby}/bin/* $out/bin
-    '';
-  };
 
-  /* for compatibility with passing extraPythonPackages as a list; added 2018-07-11 */
-  compatFun = funOrList: (if builtins.isList funOrList then
-    (_: lib.warn "passing a list as extraPythonPackages to the neovim wrapper is deprecated, pass a function as to python.withPackages instead" funOrList)
-    else funOrList);
-  extraPythonPackagesFun = compatFun extraPythonPackages;
-  extraPython3PackagesFun = compatFun extraPython3Packages;
-
-  requiredPlugins = vimUtils.requiredPlugins configure;
-  getDeps = attrname: map (plugin: plugin.${attrname} or (_:[]));
+  wrapper = structuredConfigure:
+  let
 
-  pluginPythonPackages = getDeps "pythonDependencies" requiredPlugins;
-  pythonEnv = pythonPackages.python.withPackages(ps:
-        [ ps.pynvim ]
-        ++ (extraPythonPackagesFun ps)
-        ++ (concatMap (f: f ps) pluginPythonPackages));
+    module = import ./module.nix;
 
-  pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
-  python3Env = python3Packages.python.withPackages (ps:
-        [ ps.pynvim ]
-        ++ (extraPython3PackagesFun ps)
-        ++ (concatMap (f: f ps) pluginPython3Packages));
+    # Generate init.vim configuration
+    cfg =  (lib.evalModules {
+      specialArgs = {
+        inherit vimUtils python3Packages bundlerEnv ruby pythonPackages haskellPackages;
+        inherit nodePackages;
+      };
+      modules = [
+        module
+        { customRC = structuredConfigure.configure.customRC or "";}
+        structuredConfigure
+      ];
+    }).config;
 
-  binPath = makeBinPath (optionals withRuby [rubyEnv] ++ optionals withNodeJs [nodejs]);
+    binPath = makeBinPath (optionals cfg.withRuby [cfg.rubyEnv] ++ optionals cfg.withNodeJs [nodejs]);
 
+    neovimrcFile = writeText "init.vim" cfg.neovimRC;
   in
   stdenv.mkDerivation {
       name = "neovim-${stdenv.lib.getVersion neovim}";
@@ -65,13 +45,8 @@ let
         fi
 
         makeWrapper "$(readlink -v --canonicalize-existing "${bin}")" \
-          "$out/bin/nvim" --add-flags " \
-        --cmd \"${if withNodeJs then "let g:node_host_prog='${nodePackages.neovim}/bin/neovim-node-host'" else "let g:loaded_node_provider=1"}\" \
-        --cmd \"${if withPython then "let g:python_host_prog='$out/bin/nvim-python'" else "let g:loaded_python_provider = 1"}\" \
-        --cmd \"${if withPython3 then "let g:python3_host_prog='$out/bin/nvim-python3'" else "let g:loaded_python3_provider = 1"}\" \
-        --cmd \"${if withRuby then "let g:ruby_host_prog='$out/bin/nvim-ruby'" else "let g:loaded_ruby_provider=1"}\" " \
-        --suffix PATH : ${binPath} \
-        ${optionalString withRuby '' --set GEM_HOME ${rubyEnv}/${rubyEnv.ruby.gemPath}'' }
+          "$out/bin/nvim"         --suffix PATH : ${binPath} \
+        ${optionalString cfg.withRuby '' --set GEM_HOME ${cfg.rubyEnv}/${cfg.rubyEnv.ruby.gemPath}'' }
       ''
       + optionalString (!stdenv.isDarwin) ''
         # copy and patch the original neovim.desktop file
@@ -80,17 +55,17 @@ let
           --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
           --replace 'Name=Neovim' 'Name=WrappedNeovim'
       ''
-      + optionalString withPython ''
-        makeWrapper ${pythonEnv}/bin/python $out/bin/nvim-python --unset PYTHONPATH
-      '' + optionalString withPython3 ''
-        makeWrapper ${python3Env}/bin/python3 $out/bin/nvim-python3 --unset PYTHONPATH
-      '' + optionalString withRuby ''
-        ln -s ${rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
-      '' + optionalString vimAlias ''
+      + optionalString cfg.withPython ''
+        makeWrapper ${cfg.pythonEnv}/bin/python $out/bin/nvim-python --unset PYTHONPATH
+      '' + optionalString cfg.withPython3 ''
+        makeWrapper ${cfg.python3Env}/bin/python3 $out/bin/nvim-python3 --unset PYTHONPATH
+      '' + optionalString cfg.withRuby ''
+        ln -s ${cfg.rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
+      '' + optionalString cfg.vimAlias ''
         ln -s $out/bin/nvim $out/bin/vim
-      '' + optionalString viAlias ''
+      '' + optionalString cfg.viAlias ''
         ln -s $out/bin/nvim $out/bin/vi
-      '' + optionalString (configure != {}) ''
+      '' + optionalString (cfg.updateRemotePlugins) ''
         echo "Generating remote plugin manifest"
         export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
         # Launch neovim with a vimrc file containing only the generated plugin
@@ -99,7 +74,7 @@ let
         # Only display the log on error since it will contain a few normally
         # irrelevant messages.
         if ! $out/bin/nvim \
-          -u ${vimUtils.vimrcFile (configure // { customRC = ""; })} \
+          -u ${neovimrcFile} \
           -i NONE -n \
           -E -V1rplugins.log -s \
           +UpdateRemotePlugins +quit! > outfile 2>&1; then
@@ -113,7 +88,7 @@ let
         # https://github.com/neovim/neovim/issues/9413
         wrapProgram $out/bin/nvim \
           --set NVIM_SYSTEM_RPLUGIN_MANIFEST $out/rplugin.vim \
-          --add-flags "-u ${vimUtils.vimrcFile configure}"
+          --add-flags "--cmd \"source ${neovimrcFile}\""
       '';
 
     preferLocalBuild = true;
diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 14332c700780..d94381aae4eb 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -183,7 +183,7 @@ let
 
   rtpPath = "share/vim-plugins";
 
-  vimrcFile = {
+  vimrcContent = {
     packages ? null,
     vam ? null,
     pathogen ? null,
@@ -337,7 +337,7 @@ let
       neobundleImpl = "";
 
 
-  in writeText "vimrc" ''
+  in ''
   " minimal setup, generated by NIX
   set nocompatible
 
@@ -353,10 +353,13 @@ let
   ${customRC}
   '';
 
+  vimrcFile = settings: writeText "vimrc" (vimrcContent settings);
+
 in
 
 rec {
   inherit vimrcFile;
+  inherit vimrcContent;
 
   # shell script with custom name passing [-u vimrc] [-U gvimrc] to vim
   vimWithRC = {
