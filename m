From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added YNAB paid wine package.
Date: Tue, 28 Apr 2015 03:06:03 +0000
Message-ID: <7597.patch.ae2b89734596@nixpkgs.nixlore.dev>
In-Reply-To: <7597@nixpkgs.nixlore.dev>
References: <7597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7597/commits/ae2b897345969ed498c09a3e8290f24ac76f12bc
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seamless integration same as when
using it on the windows platform. Even
dropbox sync is working and some form
of drag and drop for files.
---
 pkgs/applications/office/ynab/default.nix     | 113 ++++++++++++++++++
 .../ynab/expose_linux_dropbox_to_wine.sh      |  40 +++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 155 insertions(+)
 create mode 100644 pkgs/applications/office/ynab/default.nix
 create mode 100755 pkgs/applications/office/ynab/expose_linux_dropbox_to_wine.sh

diff --git a/pkgs/applications/office/ynab/default.nix b/pkgs/applications/office/ynab/default.nix
new file mode 100644
index 000000000000..6f428a4e7f2c
--- /dev/null
+++ b/pkgs/applications/office/ynab/default.nix
@@ -0,0 +1,113 @@
+{ stdenv, fetchurl, innoextract, wineUnstable, writeScript, makeDesktopItem }:
+
+let 
+  version = "4.3.656";
+
+  wrapped = stdenv.mkDerivation {
+    name = "ynab-wrapped-${version}";
+
+    /*
+      There was an issue with url fetching, hence the dropbox link. 
+      See <https://github.com/NixOS/nixpkgs/issues/6165>.
+    */
+    src = fetchurl {
+      #url = "http://www.youneedabudget.com/CDNOrigin/download/ynab4/liveCaptive/Win/YNAB\%204_${version}_Setup.exe";
+      url = "https://www.dropbox.com/s/1cbki88s4uejl60/YNAB4_${version}_Setup.exe?dl=0";
+      sha256 = "1llcbmj3vg43lv7h4cgyijbl0vfj0jslj8jcsmqvvrb9jjmvm6ls";
+    };
+
+    buildInputs = [ innoextract ];
+
+    unpackPhase = ''
+      innoextract -e $src
+    '';
+
+    installPhase = ''
+        mkdir -p $out/share/ynab $out/opt/ynab $out/bin 
+        cp -a app/* $out/share/ynab
+    '';
+  };
+
+  /*
+    Automatically classify the application in proper menu category.
+
+    Attempt at giving poper file association.
+
+    The `%f` allow supported files such as `*.qfx` to be opened
+    by the application. When the application is already running,
+    the instance will handle the file. One can also drag files
+    on the application's icon.
+  */
+  desktopItem = makeDesktopItem {
+    desktopName = "YNAB 4";
+    genericName = "Budget tool";
+    name = "ynab";
+    exec = "ynab %f";
+    icon = "${wrapped}/share/ynab/assets/AppIcon-48.png";
+    comment = "A proprietary budgeting software";
+    type = "Application";
+    categories = "Application;Office;Finance;";
+    mimeType = stdenv.lib.concatStringsSep ";" [
+      "application/vnd.intu.qfx"
+      "application/x-qfx"
+      "application/qif"
+      "text/qif"
+      "text/csv"
+      "application/vnd.ynab.y4backup"
+      "application/vnd.ynab.ymeta"
+      "application/vnd.ynab.yfull"
+      "application/vnd.ynab.ydiff"
+      "application/vnd.ynab.ybsettings"
+    ];
+  };
+
+  exposeDropboxScript = ./expose_linux_dropbox_to_wine.sh;
+
+  /*
+    Provide wine environement to the application without polluting
+    the whole profile with all wine's files and executables.
+
+    Adapt the expected file argument so that it points to the file
+    through the `Z:\` drive using windows style paths.
+
+    TODO: Opening a file with relative path does not work. Is
+    that expected? Could be that wine does not adapt the current
+    working directory so that it passes through `Z:\` or that
+    this does not even work on windows. 
+  */
+  ynabWrapper = writeScript "ynab_wrapper.sh" ''
+    export LD_LIBRARY_PATH=${wineUnstable}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
+    export PATH=${wineUnstable}/bin''${PATH:+:$PATH}
+
+    ${exposeDropboxScript}
+
+    A1_FILE_PATH=$(echo -n "$1" | sed s?^/?Z\:/?g | tr '/' '\\\')
+
+    echo "Adapted application arguments: =\"$A1_FILE_PATH\""
+
+    wine ${wrapped}/share/ynab/YNAB\ 4.exe "$A1_FILE_PATH"
+  '';
+
+in 
+
+stdenv.mkDerivation {
+  name = "ynab-${version}";
+
+  src = ./.;
+
+  buildInputs = [ wineUnstable wrapped ];
+
+  installPhase = ''
+    mkdir -p $out/share/applications $out/bin 
+    ln -sfT ${ynabWrapper} $out/bin/ynab
+    cp -v "${desktopItem}/share/applications/"* "$out/share/applications"
+  '';
+
+  meta = {
+    description = "A proprietary budgeting software";
+    homepage = http://www.youneedabudget.com;
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.unfree;
+  };
+
+}
diff --git a/pkgs/applications/office/ynab/expose_linux_dropbox_to_wine.sh b/pkgs/applications/office/ynab/expose_linux_dropbox_to_wine.sh
new file mode 100755
index 000000000000..6f6a830f7ee5
--- /dev/null
+++ b/pkgs/applications/office/ynab/expose_linux_dropbox_to_wine.sh
@@ -0,0 +1,40 @@
+#!/bin/sh
+
+# Assume a default wine bottle location. If `WINEPREFIX`
+# environment variable is set, this will define the
+# location of our bottle.
+WINE_BOTTLE=$HOME/.wine
+[ -z ${WINEPREFIX+x} ] || WINE_BOTTLE=$WINEPREFIX
+
+# Make sure the wine bottle gets initialized before we lauch the program so
+# that we have the oppotunity to perform our fix.
+[ -d $WINE_BOTTLE ] || (command -v wineboot > /dev/null && wineboot -i) || \
+  { echo "ERROR! Wine bottle does not exists and *wineboot* command is unavailable."; exit 1; }
+
+#
+# Implement in a more robust way the trick described at:
+# <http://forum.youneedabudget.com/discussion/16409/how-to-run-ynab-4-in-linux-using-wine>.
+#
+[ -e $HOME/.dropbox/host.db ] || \
+  { echo "INFO: User \"$USER\" does not have any dropbox setup. Cloud sync won't work."; exit 0; }
+
+
+DROPBOX_APPDATA=$WINE_BOTTLE/dosdevices/c:/users/$USER/Application\ Data/Dropbox
+
+echo "Patching \"$DROPBOX_APPDATA\" so that it maps to our linux dropbox folder..."
+mkdir -p "$DROPBOX_APPDATA"
+
+# - First line is all '0's. Propagate it as was to the target `Host.db`.
+cat $HOME/.dropbox/host.db | head -n1 > "$DROPBOX_APPDATA/Host.db"
+
+# - Take the location of the dropbox folder stored in base64 from second line of 
+#   `$HOME/.dropbox/host.db`
+# - Transcode it to its normal ascii / utf8 form (e.g.: `/home/myuser/Dropbox`)
+# - Transform this path so that it can be understood and reach from the wine machine
+#   perspective (e.g.: `Z:\home\myuser\Dropbox`)
+# - Trancode it back to base64 and store it to 
+#   `/home/myuser/.wine/dosdevices/c:/users/rgauthier/Application Data/Dropbox/Host.db`
+#   which is where *ynab* will look for the location of the dropbox folder.
+cat $HOME/.dropbox/host.db | tail -n1 | base64 -d | \
+  sed s?^/?Z\:/?g | tr '/' '\\' | base64 | \
+  tr -d '\n' >> "$DROPBOX_APPDATA/Host.db"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95bd693a9f8f..9317a54135fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12717,6 +12717,8 @@ let
 
   ykpers = callPackage ../applications/misc/ykpers {};
 
+  ynab = callPackage ../applications/office/ynab {};
+
   yoshimi = callPackage ../applications/audio/yoshimi {
     fltk = fltk13;
   };
