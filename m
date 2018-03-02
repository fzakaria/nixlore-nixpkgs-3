From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip : add some wrapper script
Date: Fri, 02 Mar 2018 10:52:20 +0000
Message-ID: <36206.patch.0ceca129655d@nixpkgs.nixlore.dev>
In-Reply-To: <36206@nixpkgs.nixlore.dev>
References: <36206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36206/commits/0ceca129655da1a7d9373b1a4988eb44f60c26e2
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/mame/default.nix | 21 +++++++---
 pkgs/misc/emulators/mame/mame.sh     | 62 ++++++++++++++++++++++++++++
 2 files changed, 78 insertions(+), 5 deletions(-)
 create mode 100755 pkgs/misc/emulators/mame/mame.sh

diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
index 5b85db0a9cd3..5c7de5831662 100644
--- a/pkgs/misc/emulators/mame/default.nix
+++ b/pkgs/misc/emulators/mame/default.nix
@@ -14,7 +14,6 @@ with stdenv.lib; stdenv.mkDerivation rec {
 
   src = fetchurl {
       url    = "https://github.com/mamedev/mame/archive/${mamename}.tar.gz";
-      #sha256 = "07bn7q919hrmqblzi0awmy3f0867pvhgcwscl4r14rqd5nvzmbqz"; # 0194
       sha256 = "0mwaq8afs0a1wcfk0acxmmg60g0bhly22w377b21icpnxhihx3di"; # 0195
     };
 
@@ -30,6 +29,8 @@ with stdenv.lib; stdenv.mkDerivation rec {
 
   #see scripts/target/mame/mess.lua
   sources="src/mame/drivers/amstrad.cpp";
+           /*src/devices/imagedev/bitbngr.cpp,
+           src/devices/bus/rs232/null_modem.cpp"; */
   subtarget = "amstrad";
 
   makeFlags = [
@@ -46,6 +47,7 @@ with stdenv.lib; stdenv.mkDerivation rec {
         "USE_SYSTEM_LIB_LUA=1" # need 5.3.4
       	"USE_SYSTEM_LIB_PORTAUDIO=1"
       	"USE_SYSTEM_LIB_SQLITE3=1"
+        "USE_BUNDLED_LIB_SDL2=0" # error while loading shared libraries: libSDL2-2.0.so.0:
         "USE_SYSTEM_LIB_UTF8PROC=1"
         "USE_SYSTEM_LIB_GLM=1"
         #"USE_SYSTEM_LIB_RAPIDJSON=1" #broken on nixos
@@ -67,21 +69,30 @@ with stdenv.lib; stdenv.mkDerivation rec {
       BINARIES = "castool chdman floptool imgtool jedutil ldresample ldverify nltool nlwav romcmp unidasm";
 
       installPhase = ''
-        mkdir -p $out/{bin,share/$name,share/man/man6}
-        cp $MAINBIN $out/bin
+        mkdir -p $out/{bin,/usr/share/mame,share/man/man6}
+        cp $MAINBIN $out/usr/share/mame
+        substitute ${./mame.sh} $out/bin/$MAINBIN \
+            --subst-var MAINBIN \
+            --subst-var out
         cp docs/man/*.6 $out/share/man/man6
-        cp -a artwork ctrlr keymaps hash language roms $out/share/$name
+        # docs ? remove *.po
+        cp -a  uismall.bdf artwork bgfx ctrlr keymaps hash ini language nl_examples \
+            plugins roms samples $out/usr/share/mame
         '' + optionalString tools ''
         mkdir -p $out/share/man/man1
         for f in $BINARIES ; do
           if [ -f $f ]
             then
               cp $f $out/bin
-              cp docs/man/$f.1 $out/share/man/man1
+              #cp docs/man/$f.1 $out/share/man/man1
           fi
         done
         '';
 
+      /* postInstall = ''
+        $out/mame/$MAINBIN -noreadconfig -showconfig > $out/share/$name/$MAINBIN.ini
+      ''; */
+
       meta = {
         homepage    = http://mamedev.org/;
         description = "Multiple Arcade Machine Emulator + Multi Emulator Super System (MESS)";
diff --git a/pkgs/misc/emulators/mame/mame.sh b/pkgs/misc/emulators/mame/mame.sh
new file mode 100755
index 000000000000..1fbab111250e
--- /dev/null
+++ b/pkgs/misc/emulators/mame/mame.sh
@@ -0,0 +1,62 @@
+#!/bin/sh
+
+# Create a variable equal to $HOME that will be used later in the ini creation
+home=('$HOME')
+
+if [ "$1" != "" ] && [ "$1" = "--newini" ]; then
+  echo "Rebuilding the ini file at $HOME/.mame/mame.ini"
+  echo "Modify this file for permanent changes to your @MAINBIN@"
+  echo "options and paths before running @MAINBIN@ again."
+  cd $HOME/.mame
+  if [ -e mame.ini ]; then
+    echo "Your old ini file has been renamed to mameini.bak"
+    mv mame.ini mameini.bak
+  fi
+  @out@/usr/share/mame/@MAINBIN@ \
+    -artpath "$home/.mame/artwork;artwork" \
+    -ctrlrpath "$home/.mame/ctrlr;ctrlr" \
+    -cheatpath "$home/.mame/cheat" \
+    -crosshairpath "$home/.mame/crosshair" \
+    -hashpath "$home/.mame/hash;hash" \
+    -inipath $home/.mame/ini \
+    -rompath $home/.mame/roms \
+    -samplepath $home/.mame/samples \
+    -cfg_directory $home/.mame/cfg \
+    -comment_directory $home/.mame/comments \
+    -diff_directory $home/.mame/diff \
+    -input_directory $home/.mame/inp \
+    -nvram_directory $home/.mame/nvram \
+    -snapshot_directory $home/.mame/snap \
+    -state_directory $home/.mame/sta \
+    -video opengl \
+    -createconfig
+elif [ ! -e $HOME/.mame ]; then
+  echo "Running @MAINBIN@ for the first time..."
+  echo "Creating an ini file for @MAINBIN@ at $HOME/.mame/mame.ini"
+  echo "Modify this file for permanent changes to your @MAINBIN@"
+  echo "options and paths before running @MAINBIN@ again."
+  mkdir $HOME/.mame
+  mkdir $HOME/.mame/{artwork,cfg,cheat,comments,crosshair,ctrlr,diff,hash,ini,inp,nvram,samples,snap,sta,roms}
+  cd $HOME/.mame
+  @out@/usr/share/mame/@MAINBIN@ \
+    -artpath "$home/.mame/artwork;artwork" \
+    -ctrlrpath "$home/.mame/ctrlr;ctrlr" \
+    -cheatpath "$home/.mame/cheat" \
+    -crosshairpath "$home/.mame/crosshair" \
+    -hashpath "$home/.mame/hash;hash" \
+    -inipath $home/.mame/ini \
+    -rompath $home/.mame/roms \
+    -samplepath $home/.mame/samples \
+    -cfg_directory $home/.mame/cfg \
+    -comment_directory $home/.mame/comments \
+    -diff_directory $home/.mame/diff \
+    -input_directory $home/.mame/inp \
+    -nvram_directory $home/.mame/nvram \
+    -snapshot_directory $home/.mame/snap \
+    -state_directory $home/.mame/sta \
+    -video opengl \
+    -createconfig
+else
+  cd @out@/usr/share/mame
+  ./@MAINBIN@ "$@"
+fi
