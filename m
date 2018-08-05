From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tree-wide: replace `bashInteractive` -> `bash.interactive`
Date: Sun, 05 Aug 2018 20:32:29 +0000
Message-ID: <44521.patch.e08ebd88012d@nixpkgs.nixlore.dev>
In-Reply-To: <44521@nixpkgs.nixlore.dev>
References: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521/commits/e08ebd88012df62573b1703f2a9d53631a0d90d3
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix           | 4 ++--
 nixos/modules/config/system-path.nix                  | 2 +-
 nixos/modules/config/users-groups.nix                 | 4 ++--
 nixos/modules/programs/bash/bash.nix                  | 6 +++---
 nixos/modules/services/cluster/kubernetes/default.nix | 4 ++--
 nixos/modules/system/boot/stage-2.nix                 | 2 +-
 pkgs/applications/misc/finalterm/default.nix          | 4 ++--
 pkgs/build-support/build-fhs-userenv/env.nix          | 2 +-
 pkgs/build-support/docker/examples.nix                | 2 +-
 pkgs/build-support/vm/default.nix                     | 2 +-
 pkgs/misc/my-env/default.nix                          | 2 +-
 pkgs/servers/x11/xquartz/default.nix                  | 4 ++--
 pkgs/tools/audio/beets/default.nix                    | 4 ++--
 pkgs/tools/misc/papis/default.nix                     | 4 ++--
 pkgs/top-level/aliases.nix                            | 2 +-
 pkgs/top-level/python-packages.nix                    | 2 +-
 16 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 398660967c52..eed31e292b82 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -135,7 +135,7 @@ in
 
     environment.shells = mkOption {
       default = [];
-      example = literalExample "[ pkgs.bashInteractive pkgs.zsh ]";
+      example = literalExample "[ pkgs.bash.interactive pkgs.zsh ]";
       description = ''
         A list of permissible login shells for user accounts.
         No need to mention <literal>/bin/sh</literal>
@@ -148,7 +148,7 @@ in
 
   config = {
 
-    system.build.binsh = pkgs.bashInteractive;
+    system.build.binsh = pkgs.bash.interactive;
 
     # Set session variables in the shell as well. This is usually
     # unnecessary, but it allows changes to session variables to take
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 361151665018..e88150b93d79 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -11,7 +11,7 @@ let
     [ config.nix.package
       pkgs.acl
       pkgs.attr
-      pkgs.bashInteractive # bash with ncurses support
+      pkgs.bash.interactive # bash with ncurses support
       pkgs.bzip2
       pkgs.coreutils
       pkgs.cpio
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index ddec21b5f6e5..a58e4c6dc558 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -122,10 +122,10 @@ let
         type = types.either types.shellPackage types.path;
         default = pkgs.shadow;
         defaultText = "pkgs.shadow";
-        example = literalExample "pkgs.bashInteractive";
+        example = literalExample "pkgs.bash.interactive";
         description = ''
           The path to the user's shell. Can use shell derivations,
-          like <literal>pkgs.bashInteractive</literal>. Don’t
+          like <literal>pkgs.bash.interactive</literal>. Don’t
           forget to enable your shell in
           <literal>programs</literal> if necessary,
           like <code>programs.zsh.enable = true;</code>.
diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 69a1a482d074..ed3ed60595f1 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -204,7 +204,7 @@ in
     # priority to allow user override using both .text and .source.
     environment.etc."inputrc".source = mkOptionDefault ./inputrc;
 
-    users.defaultUserShell = mkDefault pkgs.bashInteractive;
+    users.defaultUserShell = mkDefault pkgs.bash.interactive;
 
     environment.pathsToLink = optionals cfg.enableCompletion [
       "/etc/bash_completion.d"
@@ -219,8 +219,8 @@ in
         "/var/run/current-system/sw/bin/bash"
         "/run/current-system/sw/bin/sh"
         "/var/run/current-system/sw/bin/sh"
-        "${pkgs.bashInteractive}/bin/bash"
-        "${pkgs.bashInteractive}/bin/sh"
+        "${pkgs.bash.interactive}/bin/bash"
+        "${pkgs.bash.interactive}/bin/sh"
       ];
 
   };
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index aeaa6bd66c99..70d64b7a8a36 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -158,8 +158,8 @@ let
     mkdir -p $out
     cp ${pkgs.kubernetes.src}/cluster/centos/node/bin/mk-docker-opts.sh $out/mk-docker-opts.sh
 
-    # bashInteractive needed for `compgen`
-    makeWrapper ${pkgs.bashInteractive}/bin/bash $out/mk-docker-opts --add-flags "$out/mk-docker-opts.sh"
+    # bash.interactive needed for `compgen`
+    makeWrapper ${pkgs.bash.interactive}/bin/bash $out/mk-docker-opts --add-flags "$out/mk-docker-opts.sh"
   '';
 in {
 
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 9fd89b6319db..95661aaea07f 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -6,7 +6,7 @@ let
 
   bootStage2 = pkgs.substituteAll {
     src = ./stage-2-init.sh;
-    shellDebug = "${pkgs.bashInteractive}/bin/bash";
+    shellDebug = "${pkgs.bash.interactive}/bin/bash";
     shell = "${pkgs.bash}/bin/bash";
     isExecutable = true;
     inherit (config.nix) readOnlyStore;
diff --git a/pkgs/applications/misc/finalterm/default.nix b/pkgs/applications/misc/finalterm/default.nix
index 2c024b9fe0ed..30b8fdc65a7b 100644
--- a/pkgs/applications/misc/finalterm/default.nix
+++ b/pkgs/applications/misc/finalterm/default.nix
@@ -2,7 +2,7 @@
 , pkgconfig, cmake, libxml2, vala_0_26, intltool, libmx, gnome3, gtk3, gtk-doc
 , keybinder3, clutter-gtk, libnotify
 , libxkbcommon, xorg, udev
-, bashInteractive
+, bash
 }:
 
 with stdenv.lib;
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     substituteInPlace data/org.gnome.finalterm.gschema.xml \
-      --replace "/bin/bash" "${bashInteractive}/bin/bash"
+      --replace "/bin/bash" "${bash.interactive}/bin/bash"
 
     cmakeFlagsArray=(
       -DMINIMAL_FLAGS=ON
diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index d951fb9ab06e..cd80458027c3 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -39,7 +39,7 @@ let
   # builds.
   basePkgs = with pkgs;
     [ (if isMultiBuild then glibc_multi else glibc)
-      (toString gcc.cc.lib) bashInteractive coreutils less shadow su
+      (toString gcc.cc.lib) bash.interactive coreutils less shadow su
       gawk diffutils findutils gnused gnugrep
       gnutar gzip bzip2 xz glibcLocales
     ];
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index ec2667310cdd..5f2c8122d708 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -14,7 +14,7 @@ rec {
   bash = buildImage {
     name = "bash";
     tag = "latest";
-    contents = pkgs.bashInteractive;
+    contents = pkgs.bash.interactive;
   };
 
   # 2. service example, layered on another image
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 221e19ca5eda..e91aab478747 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -187,7 +187,7 @@ rec {
       export PATH=/bin:/usr/bin:${coreutils}/bin
       echo "Starting interactive shell..."
       echo "(To run the original builder: \$origBuilder \$origArgs)"
-      exec ${busybox}/bin/setsid ${bashInteractive}/bin/bash < /dev/${qemuSerialDevice} &> /dev/${qemuSerialDevice}
+      exec ${busybox}/bin/setsid ${bash.interactive}/bin/bash < /dev/${qemuSerialDevice} &> /dev/${qemuSerialDevice}
     fi
   '';
 
diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index fb8de9b6a71f..5cb8a59acce9 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -60,7 +60,7 @@
 { mkDerivation, substituteAll, pkgs }:
     { stdenv ? pkgs.stdenv, name, buildInputs ? []
     , propagatedBuildInputs ? [], gcc ? stdenv.cc, extraCmds ? ""
-    , cleanupCmds ? "", shell ? "${pkgs.bashInteractive}/bin/bash --norc"}:
+    , cleanupCmds ? "", shell ? "${pkgs.bash.interactive}/bin/bash --norc"}:
 
 mkDerivation {
   inherit buildInputs propagatedBuildInputs;
diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
index 3fc7aaea9c93..7767e9486958 100644
--- a/pkgs/servers/x11/xquartz/default.nix
+++ b/pkgs/servers/x11/xquartz/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, lib, buildEnv, makeFontsConf, gnused, writeScript, xorg, bashInteractive, xterm, makeWrapper, ruby
+{ stdenv, lib, buildEnv, makeFontsConf, gnused, writeScript, xorg, bash, xterm, makeWrapper, ruby
 , quartz-wm, fontconfig, xlsfonts, xfontsel
 , ttf_bitstream_vera, freefont_ttf, liberation_ttf
-, shell ? "${bashInteractive}/bin/bash"
+, shell ? "${bash.interactive}/bin/bash"
 }:
 
 # ------------
diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 8f0cc6c4f5c6..750072d4b186 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -25,7 +25,7 @@
 , enableAlternatives   ? false
 , enableCopyArtifacts  ? false
 
-, bashInteractive, bash-completion
+, bash, bash-completion
 }:
 
 assert enableAcoustid    -> pythonPackages.pyacoustid     != null;
@@ -80,7 +80,7 @@ let
   allPlugins = pluginsWithoutDeps ++ attrNames optionalPlugins;
   allEnabledPlugins = pluginsWithoutDeps ++ enabledOptionalPlugins;
 
-  testShell = "${bashInteractive}/bin/bash --norc";
+  testShell = "${bash.interactive}/bin/bash --norc";
   completion = "${bash-completion}/share/bash-completion/bash_completion";
 
   # This is a stripped down beets for testing of the external plugins.
diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
index 52e704eb52e1..fd3ec6738cea 100644
--- a/pkgs/tools/misc/papis/default.nix
+++ b/pkgs/tools/misc/papis/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, bashInteractive
+{ lib, fetchFromGitHub, bash
 , python3, vim
 }:
 
@@ -44,7 +44,7 @@ in python.pkgs.buildPythonApplication rec {
 
     export HOME=$(pwd)/check-phase
     make test
-    SH=${bashInteractive}/bin/bash make test-non-pythonic
+    SH=${bash.interactive}/bin/bash make test-non-pythonic
   '';
 
   meta = {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 12f343765607..6799711509f3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -34,7 +34,7 @@ in
 
 mapAliases ({
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = lib.hiPrio bash.interactive;
+  bashInteractive = bash.interactive;
 
   PPSSPP = ppsspp; # added 2017-10-01
   QmidiNet = qmidinet;  # added 2016-05-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e68c11028ef8..c4f5a351c1b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8974,7 +8974,7 @@ in {
       rev = "b730f880cfe85a8547f569355a21706f27ebfa78";
       sha256 = "0hh9j5zd2kc0804d2jmf1q3w5xm9l9s69hhgysbncrv5fw0414lh";
     };
-    buildInputs = with pkgs; [ bashInteractive ]; # needed for bash-completion helper
+    buildInputs = with pkgs; [ bash.interactive ]; # needed for bash-completion helper
     propagatedBuildInputs = with self; [ urlgrabber m2crypto pyyaml lxml ];
     postInstall = ''
       ln -s $out/bin/osc-wrapper.py $out/bin/osc
