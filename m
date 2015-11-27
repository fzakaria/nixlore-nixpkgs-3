From: "Adam Russell" <adamlr6+pub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: add phoebus
Date: Fri, 27 Nov 2015 03:28:13 +0000
Message-ID: <11301.patch.08df1c4c2b77@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301/commits/08df1c4c2b770cd451ceeff353eafe7bfe535e6f
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/default.nix         | 29 +++++-
 pkgs/games/dwarf-fortress/df-install-theme.in | 91 +++++++++++++++++++
 .../install-df-data-content-to-home.sh        |  5 +-
 .../dwarf-fortress/install-df-data-to-home.sh |  2 +-
 pkgs/games/dwarf-fortress/themes/phoebus.nix  | 36 ++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 6 files changed, 157 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/games/dwarf-fortress/df-install-theme.in
 create mode 100644 pkgs/games/dwarf-fortress/themes/phoebus.nix

diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
index ad2733df079d..17d82df47272 100644
--- a/pkgs/games/dwarf-fortress/default.nix
+++ b/pkgs/games/dwarf-fortress/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, fetchurl, cmake, glew, ncurses
+{ stdenv, fetchgit, fetchurl, fetchzip, cmake, glew, ncurses
 , SDL, SDL_image, SDL_ttf, gtk2, glib
 , mesa, openal, pango, atk, gdk_pixbuf, glibc, libsndfile
 # begin dfhack-only parameters
@@ -8,11 +8,13 @@
 , zlib
 # end dfhack-only parameters
 , enableDFHack ? false
+, theme ? null
 }:
 
 let
   baseVersion = "40";
   patchVersion = "24";
+
   srcs = {
     df_unfuck = fetchgit {
       url = "https://github.com/svenstaro/dwarf_fortress_unfuck";
@@ -35,6 +37,17 @@ let
   dfHackWorksWithCurrentVersion = true;
   dfHackEnabled = dfHackWorksWithCurrentVersion && enableDFHack;
 
+  themePkg = if (theme != null)
+    then
+      import (./. + ("/themes/" + theme + ".nix")) {
+        dfBaseVersion = baseVersion;
+        dfPatchVersion = patchVersion;
+        inherit fetchzip;
+      }
+    else
+      {}
+    ;
+
 in
 
 assert stdenv.system == "i686-linux";
@@ -65,10 +78,13 @@ stdenv.mkDerivation rec {
     perl
     zlib
   ];
-  src = "${srcs.df_unfuck} ${srcs.df}" + stdenv.lib.optionalString dfHackEnabled " ${srcs.dfhack}";
+  src = "${srcs.df_unfuck} ${srcs.df}"
+      + (stdenv.lib.optionalString dfHackEnabled " ${srcs.dfhack}")
+      + (stdenv.lib.optionalString (themePkg ? src) " ${themePkg.src}");
 
   sourceRoot = srcs.df_unfuck.name;
   dfHackSourceRoot = srcs.dfhack.name;
+  themeSourceRoot = if (themePkg ? sourceRoot) then themePkg.sourceRoot else "";
 
   cmakeFlags = [
     "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib}/lib/glib-2.0/include"
@@ -84,6 +100,7 @@ stdenv.mkDerivation rec {
   installDfDataContentToHome = ./install-df-data-content-to-home.sh;
   exportLibsTemplate = ./export-libs.sh.in;
   exportWorkaround = ./export-workaround.sh;
+  dfInstallThemeTemplate = ./df-install-theme.in;
 
   postUnpack = stdenv.lib.optionalString dfHackEnabled ''
     if [ "$dontMakeSourcesWritable" != 1 ]; then
@@ -134,6 +151,11 @@ stdenv.mkDerivation rec {
     touch $out/share/df_linux/hash.md5.patched
     touch $out/share/df_linux/full-hash-patched.md5
 
+    substitute $dfInstallThemeTemplate $out/bin/df-install-theme \
+        --subst-var-by stdenv_shell ${stdenv.shell} \
+        --subst-var prefix
+    chmod 755 $out/bin/df-install-theme
+
     mkdir -p $out/share/df_linux/shell
     cp $installDfDataToHome $out/share/df_linux/shell/install-df-data-to-home.sh
     cp $installDfhackDataToHome $out/share/df_linux/shell/install-dfhack-data-to-home.sh
@@ -154,7 +176,6 @@ stdenv.mkDerivation rec {
     substitute $dwarfFortressTemplate $out/bin/dwarf-fortress \
         --subst-var-by stdenv_shell ${stdenv.shell} \
         --subst-var prefix
-
     chmod 755 $out/bin/dwarf-fortress
 
     popd
@@ -187,7 +208,7 @@ stdenv.mkDerivation rec {
 
     export sourceRoot=$originalSourceRoot
     unset originalSourceRoot
-  '';
+  '' + stdenv.lib.optionalString (themePkg ? installPhase) themePkg.installPhase;
 
   fixupPhase = ''
     # Fix rpath
diff --git a/pkgs/games/dwarf-fortress/df-install-theme.in b/pkgs/games/dwarf-fortress/df-install-theme.in
new file mode 100644
index 000000000000..e8a659755b90
--- /dev/null
+++ b/pkgs/games/dwarf-fortress/df-install-theme.in
@@ -0,0 +1,91 @@
+#!@stdenv_shell@
+
+set -e
+
+data_dir=${XDG_DATA_HOME:-$HOME/.local/share}/df_linux
+pkg_dir=@prefix@/share/df_linux
+
+function install_data_files() {
+  rm -rf $data_dir/data/config
+  if [[ -d "$pkg_dir/data/config" ]]; then
+    cp -r "$pkg_dir/data/config" "$data_dir/data/config"
+    chmod -R u+w "$data_dir/data/config"
+  fi
+  cp $pkg_dir/data/art/* $data_dir/data/art/
+  chmod -R u+w "$data_dir/data/art"
+}
+
+function install_init_files() {
+  for f in $(ls $data_dir/data/init/*.txt); do
+    if [[ ! -s "$f" ]]; then
+      rm "$f"
+    fi
+  done
+  rm -f $data_dir/data/init/*.old.txt
+
+  cp -rT $pkg_dir/data/init $data_dir/data/init
+  chmod -R u+rw $data_dir/data/init
+}
+
+function install_savegame_raws() {
+  if [ ! -d $data_dir/data/save ]; then
+    return
+  fi
+
+  for savegame in $data_dir/data/save/*; do
+    if [ -d "$savegame" -a "$(basename ${savegame})" != "current" ]; then
+      rm -rf $savegame/raw
+      cp -r "$pkg_dir/raw" "$savegame/raw"
+      chmod -R u+w "$savegame/raw"
+    fi
+  done
+}
+
+function install_theme() {
+  if [[ ! -d "$data_dir" ]]; then
+    echo "Dwarf Fortress data directory not found. Exiting."
+    exit 1
+  fi
+  install_data_files
+  install_init_files
+  install_savegame_raws
+}
+
+cat << EOF
+Installing the Dwarf Fortress theme.
+
+This will overwrite your init files and raw files for your saved games,
+among others.
+
+The directories that will be affected are:
+* ${data_dir}/data/init
+* ${data_dir}/data/save/*/raw
+* ${data_dir}/data/config
+* ${data_dir}/data/art
+
+Would you like to continue?
+EOF
+
+select choice in "Yes" "No"; do
+  case "$choice" in
+    "Yes")
+      install_theme
+      echo "Done."
+      exit 0
+    ;;
+    "No")
+      echo "Exiting."
+      exit 1
+    ;;
+    *)
+      if [ "warned" == "y" ]; then
+        echo "Invalid choice. Exiting."
+        exit 1
+      else
+        echo "Invalid choice."
+        warned="y"
+      fi
+    ;;
+  esac
+done
+
diff --git a/pkgs/games/dwarf-fortress/install-df-data-content-to-home.sh b/pkgs/games/dwarf-fortress/install-df-data-content-to-home.sh
index 600af6773223..6100886fce31 100644
--- a/pkgs/games/dwarf-fortress/install-df-data-content-to-home.sh
+++ b/pkgs/games/dwarf-fortress/install-df-data-content-to-home.sh
@@ -1,4 +1,5 @@
-for link in announcement art dipscript help index initial_movies movies shader.fs shader.vs sound speech; do
-  cp -r $pkg_dir/data/$link "$data_dir/data/$link"
+find $pkg_dir/data -mindepth 1 -maxdepth 1 ! -name 'init' -printf "%f\n" | while read link
+do
+  cp -rT $pkg_dir/data/$link "$data_dir/data/$link"
   chmod -R u+rw "$data_dir/data/$link"
 done
diff --git a/pkgs/games/dwarf-fortress/install-df-data-to-home.sh b/pkgs/games/dwarf-fortress/install-df-data-to-home.sh
index 42c8c4648092..13de1c12d604 100644
--- a/pkgs/games/dwarf-fortress/install-df-data-to-home.sh
+++ b/pkgs/games/dwarf-fortress/install-df-data-to-home.sh
@@ -8,5 +8,5 @@ if [[ $(readlink $data_dir/libs) != "$pkg_dir/libs" ]]; then
   ln -s $pkg_dir/libs $data_dir/libs
 fi
 mkdir -p "$data_dir/data"
-cp -rn $pkg_dir/data/init $data_dir/data/init
+cp -rnT $pkg_dir/data/init $data_dir/data/init
 chmod -R u+rw $data_dir/data/init
diff --git a/pkgs/games/dwarf-fortress/themes/phoebus.nix b/pkgs/games/dwarf-fortress/themes/phoebus.nix
new file mode 100644
index 000000000000..a26abf207d4f
--- /dev/null
+++ b/pkgs/games/dwarf-fortress/themes/phoebus.nix
@@ -0,0 +1,36 @@
+{ dfBaseVersion
+, dfPatchVersion
+, fetchzip
+, ...
+}:
+
+let
+
+  phoebusVersion = "00";
+  phoebusFileName = "Phoebus_${dfBaseVersion}_${dfPatchVersion}v${phoebusVersion}";
+
+in rec {
+
+  src = fetchzip {
+    name = phoebusFileName;
+    url = "http://dffd.bay12games.com/download.php?id=2430&f=${phoebusFileName}.zip";
+    sha256 = "0fb68r6fd7v67mbh2439ygqrmdk4pw94gd293fqxb9qg71ilrb6s";
+    stripRoot = false;
+  };
+
+  sourceRoot = src.name;
+
+  installPhase = ''
+    pushd ../../$themeSourceRoot
+
+    cp data/init/phoebus/* $out/share/df_linux/data/init/
+    cp -rT raw $out/share/df_linux/raw
+    mkdir -p $out/share/df_linux/data/config
+    cp data/config/* $out/share/df_linux/data/config/
+    cp data/art/* $out/share/df_linux/data/art/
+
+    popd
+  '';
+
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe50da49b0ec..577bef830007 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13926,6 +13926,7 @@ let
     };
     inherit (pkgsi686Linux.perlPackages) XMLLibXML XMLLibXSLT;
     enableDFHack = config.dwarfFortress.enableDFHack or false;
+    theme = config.dwarfFortress.theme or null;
   };
 
   dwarf-therapist = callPackage ../games/dwarf-therapist { };
