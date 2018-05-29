From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] messenger-for-desktop: remove
Date: Tue, 29 May 2018 20:22:39 +0000
Message-ID: <41224.patch.1a6e67e93d78@nixpkgs.nixlore.dev>
In-Reply-To: <41224@nixpkgs.nixlore.dev>
References: <41224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41224/commits/1a6e67e93d78f1edc576dcf9d7cb78a3e44df249
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../messenger-for-desktop/default.nix         | 104 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 2 files changed, 105 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
deleted file mode 100644
index 37a3746669b1..000000000000
--- a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  stdenv, fetchurl, dpkg, alsaLib, atk, cairo, cups, curl, dbus, expat,
-  fontconfig, freetype, glib, gnome2, libnotify, nspr, nss, systemd, xorg
-}:
-
-with stdenv.lib;
-
-let
-
-  version = "2.0.6";
-
-  rpath = makeLibraryPath [
-    alsaLib
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig
-    freetype
-    glib
-    gnome2.GConf
-    gnome2.gdk_pixbuf
-    gnome2.gtk
-    gnome2.pango
-    libnotify
-    nspr
-    nss
-    stdenv.cc.cc
-    systemd
-
-    xorg.libxkbfile
-    xorg.libX11
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libXScrnSaver
-  ] + ":${stdenv.cc.cc.lib}/lib64";
-
-  src =
-    if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://github.com/aluxian/Messenger-for-Desktop/releases/download/v2.0.6/messengerfordesktop-2.0.6-linux-amd64.deb";
-        sha256 = "bf3f3ed9ac46ceb4b7dffbeb33c7d15bbcbfcdd141c4dbfbb620e8bfefae906b";
-      }
-    else
-      throw "Messenger for Desktop is not supported on ${stdenv.system}";
-
-in stdenv.mkDerivation {
-  name = "messenger-for-desktop-${version}";
-
-  inherit src;
-
-  buildInputs = [ dpkg ];
-  unpackPhase = "true";
-  buildCommand = ''
-    mkdir -p $out
-    dpkg -x $src $out
-
-    mv $out/usr/share $out/share
-    mv $out/opt/messengerfordesktop $out/libexec
-    rmdir $out/usr $out/opt
-
-    chmod -R g-w $out
-
-    # patch the binaries
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
-      patchelf --set-rpath ${rpath}:$out/libexec $file || true
-    done
-
-    # add symlink to bin
-    mkdir -p $out/bin
-    ln -s $out/libexec/messengerfordesktop $out/bin/messengerfordesktop
-
-    # Fix the desktop link
-    substituteInPlace $out/share/applications/messengerfordesktop.desktop                 \
-      --replace /opt/messengerfordesktop/messengerfordesktop $out/bin/messengerfordesktop 
-  '';
-
-  meta = {
-    description = "Bring messenger.com to your Linux desktop.";
-    longDescription = ''
-      A simple & beautiful desktop client for Facebook Messenger. Chat without
-      distractions on macOS, Windows and Linux. Not affiliated with Facebook.
-      This is NOT an official product.
-    '';
-    homepage = https://messengerfordesktop.org;
-    license = licenses.mit;
-    maintainers = [
-      maintainers.shawndellysse
-    ];
-    platforms = [
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 889d2040dc09..9f3e3f88cb10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21486,7 +21486,6 @@ with pkgs;
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { inherit (darwin) cctools; };
 
   chrome-gnome-shell = callPackage  ../desktops/gnome-3/extensions/chrome-gnome-shell {};
-  messenger-for-desktop = callPackage ../applications/networking/instant-messengers/messenger-for-desktop {};
 
   NSPlist = callPackage ../development/libraries/NSPlist {};
 
