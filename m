From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Init NixUP.
Date: Fri, 14 Aug 2015 12:40:12 +0000
Message-ID: <9250.patch.ca939b7a12c8@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/ca939b7a12c85c879906e596742668315b8e77c5
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the NixUP module system.
---
 nixup/default.nix                             |  17 ++
 nixup/lib/eval-config.nix                     |  58 +++++
 nixup/modules/config/nix.nix                  |  20 ++
 nixup/modules/config/packages.nix             |  79 +++++++
 nixup/modules/misc/legacy-nixpkgs-config.nix  |  61 ++++++
 nixup/modules/module-list.nix                 |  11 +
 nixup/modules/nixpkgs.nix                     |  92 ++++++++
 nixup/modules/nixup/activation.nix            | 128 +++++++++++
 nixup/modules/nixup/build.nix                 |  49 +++++
 nixup/modules/nixup/make-managed.sh           |  66 ++++++
 nixup/modules/nixup/resource-files.nix        | 200 ++++++++++++++++++
 .../modules/nixup/switch-to-configuration.nix |  31 +++
 nixup/modules/nixup/systemd.nix               |  29 +++
 13 files changed, 841 insertions(+)
 create mode 100644 nixup/default.nix
 create mode 100644 nixup/lib/eval-config.nix
 create mode 100644 nixup/modules/config/nix.nix
 create mode 100644 nixup/modules/config/packages.nix
 create mode 100644 nixup/modules/misc/legacy-nixpkgs-config.nix
 create mode 100644 nixup/modules/module-list.nix
 create mode 100644 nixup/modules/nixpkgs.nix
 create mode 100644 nixup/modules/nixup/activation.nix
 create mode 100644 nixup/modules/nixup/build.nix
 create mode 100644 nixup/modules/nixup/make-managed.sh
 create mode 100644 nixup/modules/nixup/resource-files.nix
 create mode 100644 nixup/modules/nixup/switch-to-configuration.nix
 create mode 100644 nixup/modules/nixup/systemd.nix

diff --git a/nixup/default.nix b/nixup/default.nix
new file mode 100644
index 000000000000..9e45aef261f7
--- /dev/null
+++ b/nixup/default.nix
@@ -0,0 +1,17 @@
+{ configuration ? import ../nixos/lib/from-env.nix "NIXUP_CONFIG" <nixup-config>
+, system ? builtins.currentSystem
+}:
+
+let
+
+  eval = import ./lib/eval-config.nix {
+    modules = [ configuration { nixpkgs.system = system; } ];
+  };
+
+in
+
+{
+  inherit (eval) config options;
+
+  profile = eval.config.nixup.build.profile;
+}
diff --git a/nixup/lib/eval-config.nix b/nixup/lib/eval-config.nix
new file mode 100644
index 000000000000..49966c8b0601
--- /dev/null
+++ b/nixup/lib/eval-config.nix
@@ -0,0 +1,58 @@
+# From an end-user configuration file (`configuration'), build a NixUP
+# configuration object (`config') from which we can retrieve option
+# values.
+
+# !!! Please think twice before adding to this argument list!
+# Ideally eval-config.nix would be an extremely thin wrapper
+# around lib.evalModules, so that modular systems that have nixos configs
+# as subcomponents (e.g. the container feature, or nixops if network
+# expressions are ever made modular at the top level) can just use
+# types.submodule instead of using eval-config.nix
+{ # !!! system can be set modularly, would be nice to remove
+  system ? builtins.currentSystem
+, # !!! is this argument needed any more? The pkgs argument can
+  # be set modularly anyway.
+  pkgs ? null
+, # !!! what do we gain by making this configurable?
+  baseModules ? import ../modules/module-list.nix
+, # !!! See comment about args in lib/modules.nix
+  extraArgs ? {}
+, modules
+, # !!! See comment about check in lib/modules.nix
+  check ? true
+, prefix ? []
+, lib ? import <nixpkgs/lib>
+}:
+
+let extraArgs_ = extraArgs; pkgs_ = pkgs; system_ = system;
+in
+
+let
+  pkgsModule = rec {
+    _file = ./eval-config.nix;
+    key = _file;
+    config = {
+      nixpkgs.system = lib.mkDefault system_;
+      _module.args.pkgs = lib.mkIf (pkgs_ != null) (lib.mkForce pkgs_);
+    };
+  };
+
+in rec {
+
+  # Merge the option definitions in all modules, forming the full
+  # system configuration.
+  inherit (lib.evalModules {
+    inherit prefix check;
+    modules = modules ++ baseModules ++ [ pkgsModule ];
+    args = extraArgs;
+    specialArgs = { modulesPath = ../modules; };
+  }) config options;
+
+  # These are the extra arguments passed to every module.  In
+  # particular, Nixpkgs is passed through the "pkgs" argument.
+  extraArgs = extraArgs_ // {
+    inherit modules baseModules;
+  };
+
+  inherit (config._module.args) pkgs;
+}
diff --git a/nixup/modules/config/nix.nix b/nixup/modules/config/nix.nix
new file mode 100644
index 000000000000..98967b3b5037
--- /dev/null
+++ b/nixup/modules/config/nix.nix
@@ -0,0 +1,20 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  options = {
+
+    nix.package = mkOption {
+      type = types.package;
+      default = pkgs.nix;
+      description = ''
+        This option specifies the Nix package instance to use
+        within the nixuser-rebuild command.
+      '';
+    };
+
+  };
+
+}
diff --git a/nixup/modules/config/packages.nix b/nixup/modules/config/packages.nix
new file mode 100644
index 000000000000..1e9f7d4e0b68
--- /dev/null
+++ b/nixup/modules/config/packages.nix
@@ -0,0 +1,79 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  userPath = pkgs.buildEnv {
+    name = "user-path";
+    paths = config.user.packages;
+    pathsToLink = config.user.pathsToLink;
+    ignoreCollisions = true;
+    # !!! Hacky, should modularise.
+    postBuild =
+      ''
+        if [ -x $out/bin/update-mime-database -a -w $out/share/mime/packages ]; then
+            XDG_DATA_DIRS=$out/share $out/bin/update-mime-database -V $out/share/mime > /dev/null
+        fi
+
+        if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then
+            $out/bin/gtk-update-icon-cache $out/share/icons/hicolor
+        fi
+
+        if [ -x $out/bin/glib-compile-schemas -a -w $out/share/glib-2.0/schemas ]; then
+            $out/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+        fi
+
+        if [ -x $out/bin/update-desktop-database -a -w $out/share/applications ]; then
+            $out/bin/update-desktop-database $out/share/applications
+        fi
+      '';
+  };
+
+in
+
+{
+
+  options = {
+
+    user.packages = mkOption {
+      default = [];
+      type = types.listOf types.path;
+      example = literalExample "with config.nixpkgs.pkgs; [ firefox thunderbird ]";
+      description = ''
+        The set of packages that appear in
+        <filename>$XDG_RUNTIME_DIR/nixup/active-profile/sw</filename>. These packages are
+        automatically updated every time you rebuild the user profile.
+      '';
+    };
+
+    user.pathsToLink = mkOption {
+      type = types.listOf types.str;
+      default = [
+        "/bin"
+        "/etc/xdg"
+        "/info"
+        "/man"
+        "/sbin"
+        "/share/emacs"
+        "/share/vim-plugins"
+        "/share/org"
+        "/share/info"
+        "/share/terminfo"
+        "/share/man"
+      ];
+      example = ["/"];
+      description = ''
+        List of directories to be symlinked in <filename>$XDG_RUNTIME_DIR/nixup/active-profile/sw</filename>.
+      '';
+    };
+
+  };
+
+  config = {
+    nixup.build.userPath = userPath;
+    nixup.buildCommands = ''
+      ln -s ${userPath} $out/sw
+    '';
+  };
+}
diff --git a/nixup/modules/misc/legacy-nixpkgs-config.nix b/nixup/modules/misc/legacy-nixpkgs-config.nix
new file mode 100644
index 000000000000..462c8ce54517
--- /dev/null
+++ b/nixup/modules/misc/legacy-nixpkgs-config.nix
@@ -0,0 +1,61 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.nixpkgs;
+
+
+  # The contents of the configuration file found at $NIXPKGS_CONFIG or
+  # $HOME/.nixpkgs/config.nix.
+  # for NIXOS (nixos-rebuild): use nixpkgs.config option
+  nixpkgs_config =
+    let
+      toPath = builtins.toPath;
+      getEnv = x: if builtins ? getEnv then builtins.getEnv x else "";
+      pathExists = name:
+        builtins ? pathExists && builtins.pathExists (toPath name);
+
+      configFile = getEnv "NIXPKGS_CONFIG";
+      homeDir = getEnv "HOME";
+      configFile2 = homeDir + "/.nixpkgs/config.nix";
+
+      configExpr =
+        if configFile != "" && pathExists configFile then import (toPath configFile)
+        else if homeDir != "" && pathExists configFile2 then import (toPath configFile2)
+        else {};
+
+    in
+      # allow both:
+      # { /* the config */ } and
+      # { pkgs, ... } : { /* the config */ }
+      if builtins.isFunction configExpr
+        then configExpr { inherit pkgs; }
+        else configExpr;
+
+in
+
+{
+  options = {
+
+    nixpkgs.includeLegacyConfig = mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        Merge legacy nixpkgs configuration from "~/.nixpkgs/config.nix"
+        into the "nixpkgs.config" option.
+        NOTE: The option will default to "false" after a transition period.
+              So move your configuration from "~/.nixpkgs/config.nix" into
+              "$XDG_CONFIG_HOME/nixup/profile.nix" under the "nixpkgs.config" option.
+      '';
+    };
+
+  };
+
+  config = {
+
+    nixpkgs.config = mkIf cfg.includeLegacyConfig nixpkgs_config;
+
+  };
+}
diff --git a/nixup/modules/module-list.nix b/nixup/modules/module-list.nix
new file mode 100644
index 000000000000..43d79e41bd10
--- /dev/null
+++ b/nixup/modules/module-list.nix
@@ -0,0 +1,11 @@
+[ ./nixpkgs.nix
+  ./config/nix.nix
+  ./config/packages.nix
+  ../../nixos/modules/misc/assertions.nix
+  ./misc/legacy-nixpkgs-config.nix
+  ./nixup/activation.nix
+  ./nixup/build.nix
+  ./nixup/resource-files.nix
+  ./nixup/switch-to-configuration.nix
+  ./nixup/systemd.nix
+]
diff --git a/nixup/modules/nixpkgs.nix b/nixup/modules/nixpkgs.nix
new file mode 100644
index 000000000000..b48486003d5e
--- /dev/null
+++ b/nixup/modules/nixpkgs.nix
@@ -0,0 +1,92 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+
+  isConfig = x:
+    builtins.isAttrs x || builtins.isFunction x;
+
+  optCall = f: x:
+    if builtins.isFunction f
+    then f x
+    else f;
+
+  mergeConfig = lhs_: rhs_:
+    let
+      lhs = optCall lhs_ { inherit pkgs; };
+      rhs = optCall rhs_ { inherit pkgs; };
+    in
+    lhs // rhs //
+    optionalAttrs (lhs ? packageOverrides) {
+      packageOverrides = pkgs:
+        optCall lhs.packageOverrides pkgs //
+        optCall (attrByPath ["packageOverrides"] ({}) rhs) pkgs;
+    };
+
+  configType = mkOptionType {
+    name = "nixpkgs config";
+    check = traceValIfNot isConfig;
+    merge = args: fold (def: mergeConfig def.value) {};
+  };
+
+in
+
+{
+  options = {
+    nixpkgs.path = mkOption {
+      type = types.path;
+      example = "/home/user/dev/nixpkgs";
+      description = ''
+        Location of the collection of packages which is used for building
+        the current user profile.  This is also useful for building profile
+        against either bleeding-edge recipes or archived version of the
+        recipes.
+      '';
+    };
+
+    nixpkgs.config = mkOption {
+      default = {};
+      example = literalExample
+        ''
+          { firefox.enableGeckoMediaPlayer = true;
+            packageOverrides = pkgs: {
+              firefox60Pkgs = pkgs.firefox60Pkgs.override {
+                enableOfficialBranding = true;
+              };
+            };
+          }
+        '';
+      type = configType;
+      description = ''
+        The configuration of the Nix Packages collection.  (For
+        details, see the Nixpkgs documentation.)  It allows you to set
+        package configuration options, and to override packages
+        globally through the <varname>packageOverrides</varname>
+        option.  The latter is a function that takes as an argument
+        the <emphasis>original</emphasis> Nixpkgs, and must evaluate
+        to a set of new or overridden packages.
+      '';
+    };
+
+    nixpkgs.system = mkOption {
+      type = types.str;
+      example = "i686-linux";
+      description = ''
+        Specifies the Nix platform type for which NixOS should be built.
+        If unset, it defaults to the platform type of your host system.
+        Specifying this option is useful when doing distributed
+        multi-platform deployment, or when building virtual machines.
+      '';
+    };
+
+  };
+
+  config = {
+    nixpkgs.path = <nixpkgs>;
+
+    _module.args.pkgs = import config.nixpkgs.path {
+      inherit (config.nixpkgs) system config;
+    };
+  };
+}
diff --git a/nixup/modules/nixup/activation.nix b/nixup/modules/nixup/activation.nix
new file mode 100644
index 000000000000..7226077bc618
--- /dev/null
+++ b/nixup/modules/nixup/activation.nix
@@ -0,0 +1,128 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  addAttributeName = mapAttrs (a: v: v // {
+    text = ''
+      #### Activation script snippet ${a}:
+      ${v.text}
+    '';
+  });
+
+  path = [ pkgs.coreutils ];
+
+  activateScript = pkgs.writeScript "user-profile-activate" config.nixup.activationScripts;
+
+in
+
+{
+
+  options = {
+
+    nixup.activationScripts = mkOption {
+      default = {};
+
+      example = {
+        aliasIfconfig = {
+          text = ''
+            # Some local configuration
+            if ifconfig > /dev/null 2>&1; then
+              :
+            elif test -x /sbin/ifconfig; then
+              ln -s /sbin/ifconfig ~/.usr/bin/ifconfig
+            fi
+          '';
+          deps = [ "setupLocalUsr" ];
+        };
+      };
+
+      description = ''
+        A set of shell script fragments that are executed when a NixUP
+        user configuration is activated. Since these
+        are executed every time you login or run
+        <command>nixup-rebuild</command>, it's important that they are
+        idempotent and fast.
+      '';
+
+      type = types.attrsOf types.unspecified; # FIXME
+
+      apply = set:
+        ''
+          #! ${pkgs.stdenv.shell}
+
+          if [ -n "''${NIXUP_RUNTIME_DIR:?'NIXUP_RUNTIME_DIR not set'}" ]; then
+              echo "Activating NixUP user environment..."
+          fi
+
+          export PATH=/empty
+          for i in ${toString path}; do
+              PATH=$PATH:$i/bin:$i/sbin
+          done
+
+          _status=0
+          trap "_status=1" ERR
+
+          # Ensure a consistent umask.
+          umask 0022
+
+          # NixUP runtime directory.
+          mkdir -m 0755 -p $NIXUP_RUNTIME_DIR
+
+          # NixUP garbage collector roots directory.
+          export NIXUP_USER_GCROOTS_DIR=/nix/var/nix/gcroots/nixup/$USER
+
+          # Clean up a previously failed activation
+          rm -f $NIXUP_RUNTIME_DIR/old-active-profile
+          rm -f $NIXUP_USER_GCROOTS_DIR/old-active-profile
+
+          # Move currently active profile out of the way
+          if [ -e $NIXUP_RUNTIME_DIR/active-profile ]; then
+              cp -d $NIXUP_RUNTIME_DIR/active-profile $NIXUP_RUNTIME_DIR/old-active-profile
+          fi
+          if [ -e $NIXUP_USER_GCROOTS_DIR/active-profile ]; then
+              mv $NIXUP_USER_GCROOTS_DIR/active-profile $NIXUP_USER_GCROOTS_DIR/old-active-profile
+          fi
+
+          # Prevent the current configuration from being garbage-collected.
+          ln -sfn @out@ $NIXUP_USER_GCROOTS_DIR/active-profile
+
+          # Set new active profile.
+          ln -sfn @out@ $NIXUP_RUNTIME_DIR/active-profile
+
+          ${
+            let
+              set' = mapAttrs (n: v: if isString v then noDepEntry v else v) set;
+              withHeadlines = addAttributeName set';
+            in textClosureMap id (withHeadlines) (attrNames withHeadlines)
+          }
+
+          # Mark old configuration for garbage collection.
+          rm -f $NIXUP_USER_GCROOTS_DIR/old-active-profile
+
+          # Allow to keep old profile for later use in, e.g., switch-to-configuration.pl
+          if [ -z $NIXUP_ACTIVATE_NO_CLEANUP ]; then
+              # Remove old configuration.
+              rm -f $NIXUP_RUNTIME_DIR/old-active-profile
+          fi
+
+          # Make his configuration the current configuration.
+          ln -sfn "$NIXUP_RUNTIME_DIR/active-profile/sw" $HOME/.nix-profile
+
+          exit $_status
+        '';
+
+    };
+
+  };
+
+  config = {
+    nixup.buildCommands = ''
+      cp ${toString activateScript} $out/activate
+      substituteInPlace $out/activate --subst-var out
+      chmod u+x $out/activate
+      unset activationScript
+    '';
+  };
+}
diff --git a/nixup/modules/nixup/build.nix b/nixup/modules/nixup/build.nix
new file mode 100644
index 000000000000..0e644f8e4f6c
--- /dev/null
+++ b/nixup/modules/nixup/build.nix
@@ -0,0 +1,49 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  profile = pkgs.stdenv.mkDerivation {
+    name = "nixup-profile";
+    preferLocalBuild = true;
+    buildCommand = ''
+      mkdir $out
+
+      ${config.nixup.buildCommands}
+    '';
+  };
+
+in
+
+{
+  options = {
+    nixup.build = mkOption {
+      internal = true;
+      type = types.attrsOf types.package;
+      default = {};
+      description = ''
+        Attribute set of derivations used to setup the system.
+      '';
+    };
+
+    nixup.buildCommands = mkOption {
+      internal = true;
+      type = types.lines;
+      default = [];
+      example = literalExample ''
+        "ln -s ${pkgs.firefox} $out/firefox-stable"
+     '';
+      description = ''
+        List of commands to build and install the content of the profile
+        directory.
+      '';
+    };
+  };
+
+  config = {
+
+    nixup.build.profile = profile;
+
+  };
+}
diff --git a/nixup/modules/nixup/make-managed.sh b/nixup/modules/nixup/make-managed.sh
new file mode 100644
index 000000000000..4f7dbbfdd180
--- /dev/null
+++ b/nixup/modules/nixup/make-managed.sh
@@ -0,0 +1,66 @@
+source $stdenv/setup
+
+mkdir -p $out/sources
+mkdir -p $out/dynamics
+mkdir -p $out/volatiles
+mkdir -p $out/modes
+mkdir -p $out/uids
+mkdir -p $out/gids
+
+set -f
+targets_=($targets)
+sources_=($sources)
+dynamics_=($dynamics)
+volatiles_=($volatiles)
+modes_=($modes)
+users_=($users)
+groups_=($groups)
+set +f
+
+for ((i = 0; i < ${#targets_[@]}; i++)); do
+    source="${sources_[$i]}"
+    target="${targets_[$i]}"
+
+    if [[ "$source" =~ '*' ]]; then
+
+        # If the source name contains '*', perform globbing.
+        mkdir -p $out/sources/$target
+        for fn in $source; do
+            ln -s "$fn" $out/sources/$target/
+        done
+
+    else
+        
+        mkdir -p $out/sources/$(dirname $target)
+        if ! [ -e $out/sources/$target ]; then
+            ln -s $source $out/sources/$target
+        else
+            echo "duplicate entry $target -> $source"
+            if test "$(readlink $out/sources/$target)" != "$source"; then
+                echo "mismatched duplicate entry $(readlink $out/sources/$target) <-> $source"
+                exit 1
+            fi
+        fi
+
+        if test "${dynamics_[$i]}" == true; then
+            mkdir -p $out/dynamics/$(dirname $target)
+            touch $out/dynamics/$target
+        fi
+
+        if test "${volatiles_[$i]}" == true; then
+            mkdir -p $out/volatiles/$(dirname $target)
+            touch $out/volatiles/$target
+        fi
+
+        if test "${modes_[$i]}" != symlink; then
+            mkdir -p $out/modes/$(dirname $target)
+            echo "${modes_[$i]}"  > $out/modes/$target
+            mkdir -p $out/uids/$(dirname $target)
+            echo "${users_[$i]}"  > $out/uids/$target
+            mkdir -p $out/gids/$(dirname $target)
+            echo "${groups_[$i]}" > $out/gids/$target
+        fi
+        
+    fi
+done
+
diff --git a/nixup/modules/nixup/resource-files.nix b/nixup/modules/nixup/resource-files.nix
new file mode 100644
index 000000000000..2fc3c1b9d25c
--- /dev/null
+++ b/nixup/modules/nixup/resource-files.nix
@@ -0,0 +1,200 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  managed' = filter (f: f.enable) (attrValues config.user.files);
+
+  managed = pkgs.stdenvNoCC.mkDerivation {
+    name = "managed";
+
+    builder = ./make-managed.sh;
+
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    /* !!! Use toXML. */
+    targets = map (x: x.target) managed';
+    sources = map (x: x.source) managed';
+    dynamics = map (x: x.dynamic) managed';
+    volatiles = map (x: x.volatile) managed';
+    modes = map (x: x.mode) managed';
+    users  = map (x: x.user) managed';
+    groups  = map (x: x.group) managed';
+  };
+in
+
+{
+  options = {
+    user.files = mkOption rec {
+      default = {};
+      type = types.loaOf (types.submodule options);
+      example = literalExample ''
+        [ { target = ".ssh/config";
+            content = "
+              Host home.my-domain.name
+              User seti
+            ";
+          }
+          { target = ".gitconfig";
+            source = ./gitconfig;
+          }
+        ]
+      '';
+      description = ''
+        Set of files that have to be linked in the home directory.
+      '';
+
+      options = { name, config, ... }: {
+        options = {
+          enable = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Whether this <filename>~/.</filename> file should be generated.  This
+              option allows specific <filename>~/.</filename> files to be disabled.
+            '';
+          };
+
+          target = mkOption {
+            type = types.relativePath;
+            description = ''
+              Name of symlink (relative to <filename>~/.</filename>).
+              Defaults to the attribute name.
+            '';
+          };
+
+          dynamic = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              WARNING: USE WITH CARE!!
+
+              Execute the file instead of linking or copying it.
+
+              The file is expected to be an executable that receives the "target" filename
+              as its only input parameter and then generates the "target" file dynamically.
+              So it is possible for the executable to alter its behaviour depending on the
+              current "target" file and e.g. initialize, upgrade or reset an existing file.
+              The executable is re-executed with every run of the top-level activation script
+              and is expected to behave as idempotent as sensible.
+            '';
+          };
+
+          volatile = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Expect the content of the file to change after being generated.
+              That option disables warnings if the managed file is modified directly.
+            '';
+          };
+
+          content = mkOption {
+            default = null;
+            type = types.nullOr types.lines;
+            description = "Content of the file.";
+          };
+
+          source = mkOption {
+            type = types.path;
+            description = "Path of the source file.";
+          };
+
+          mode = mkOption {
+            type = types.str;
+            default = "symlink";
+            example = "0600";
+            description = ''
+              If set to something else than <literal>symlink</literal>,
+              the file is copied instead of symlinked, with the given
+              file mode.
+            '';
+          };
+
+          uid = mkOption {
+            default = 0;
+            type = types.int;
+            description = ''
+              UID of created file. Only takes affect when the file is
+              copied (that is, the mode is not 'symlink').
+              '';
+          };
+
+          gid = mkOption {
+            default = 0;
+            type = types.int;
+            description = ''
+              GID of created file. Only takes affect when the file is
+              copied (that is, the mode is not 'symlink').
+            '';
+          };
+
+          user = mkOption {
+            default = "+${toString config.uid}";
+            type = types.str;
+            description = ''
+              User name of created file.
+              Only takes affect when the file is copied (that is, the mode is not 'symlink').
+              Changing this option takes precedence over <literal>uid</literal>.
+            '';
+          };
+
+          group = mkOption {
+            default = "+${toString config.gid}";
+            type = types.str;
+            description = ''
+              Group name of created file.
+              Only takes affect when the file is copied (that is, the mode is not 'symlink').
+              Changing this option takes precedence over <literal>gid</literal>.
+            '';
+          };
+
+        };
+
+        config = {
+          target = mkDefault name;
+          source = mkIf (config.content != null)
+            (mkDefault (pkgs.writeText "managed-${name}" config.content));
+        };
+      };
+
+    };
+  };
+
+  config = {
+    nixup.buildCommands = ''
+      mkdir -p $out
+      ln -s ${managed} $out/resources
+
+      ##
+      ## create resource linking/unlinking/switching commands
+      ## NOTE: The commands link directly to the derivation of the profile, and not to $NIXUP_RUNTIME_DIR/active-profile!
+      ##
+      mkdir -p $out/bin
+
+      echo "#! ${pkgs.stdenv.shell}" > $out/bin/nixup-resources-link
+      echo "/run/wrappers/bin/resource-manager link \$HOME ${managed}" >> $out/bin/nixup-resources-link
+      chmod +x $out/bin/nixup-resources-link
+
+      echo "#! ${pkgs.stdenv.shell}" > $out/bin/nixup-resources-unlink
+      echo "/run/wrappers/bin/resource-manager unlink \$HOME ${managed}" >> $out/bin/nixup-resources-unlink
+      chmod +x $out/bin/nixup-resources-unlink
+
+      echo "#! ${pkgs.stdenv.shell}" > $out/bin/nixup-resources-cleanup
+      echo "/run/wrappers/bin/resource-manager cleanup \$HOME" >> $out/bin/nixup-resources-cleanup
+      chmod +x $out/bin/nixup-resources-cleanup
+    '';
+
+    nixup.activationScripts.resourceFiles = ''
+      echo "Setting up resource files ..."
+      if [ -L "$NIXUP_USER_GCROOTS_DIR/old-active-profile" ];
+      then
+          /run/wrappers/bin/resource-manager switch $HOME `${pkgs.coreutils}/bin/readlink $NIXUP_USER_GCROOTS_DIR/old-active-profile/resources` ${managed}
+      else
+          #TODO: implement "cleanup"# /run/wrappers/bin/resource-manager cleanup $HOME ${managed}
+          /run/wrappers/bin/resource-manager link $HOME ${managed}
+      fi
+    '';
+  };
+}
diff --git a/nixup/modules/nixup/switch-to-configuration.nix b/nixup/modules/nixup/switch-to-configuration.nix
new file mode 100644
index 000000000000..01351ea16c7b
--- /dev/null
+++ b/nixup/modules/nixup/switch-to-configuration.nix
@@ -0,0 +1,31 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  config = {
+
+    nixup.buildCommands = ''
+      mkdir -p $out/bin
+      export perl="${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl";
+      export coreutils=${pkgs.coreutils}
+      export systemd=${config.systemd.package}
+      export flavour='nixup'
+      export installBootLoader='/dev/null'
+      export utillinux='/dev/null'
+      substituteAll ${../../../nixos/modules/system/activation/switch-to-configuration.pl} $out/bin/switch-to-configuration
+      chmod +x $out/bin/switch-to-configuration
+    '';
+
+    nixup.activationScripts.resourceFiles = ''
+      echo "Setting up systemd user services ..."
+      mkdir -p ''${XDG_RUNTIME_DIR:-/run/user/$(id -u $USER)}/systemd
+      if [ ! -L "''${XDG_RUNTIME_DIR:-/run/user/$(id -u $USER)}/systemd/user" ]; then
+          ln -sf $NIXUP_RUNTIME_DIR/active-profile/systemd ''${XDG_RUNTIME_DIR:-/run/user/$(id -u $USER)}/systemd/user
+      fi
+    '';
+
+  };
+
+}
diff --git a/nixup/modules/nixup/systemd.nix b/nixup/modules/nixup/systemd.nix
new file mode 100644
index 000000000000..c5c58fe66bc1
--- /dev/null
+++ b/nixup/modules/nixup/systemd.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, utils, ... }:
+
+let
+  config_ = {
+    systemd = config.systemd // { user = config.user; };
+  };
+
+  wrapper = import ../../../nixos/modules/system/boot/systemd.nix { config=config_; inherit lib pkgs utils; };
+
+  systemd-lib = import ../../../nixos/modules/system/boot/systemd-lib.nix { config=config_; inherit lib pkgs; };
+in
+
+{
+  options = {
+    systemd = { inherit (wrapper.options.systemd) package packages defaultUnit ctrlAltDelUnit globalEnvironment; };
+
+    user = wrapper.options.systemd.user;
+  };
+
+  config = {
+    nixup.buildCommands = ''
+      ln -s ${config.nixup.build.systemd} $out/systemd
+    '';
+
+    nixup.build.systemd = systemd-lib.generateUnits "user" config.user.units [] [];
+
+    user = { inherit (wrapper.config.systemd.user) units timers; };
+  };
+}
