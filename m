From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 31 May 2017 23:11:48 +0000
Message-ID: <25600.c305344226@nixpkgs.nixlore.dev>
In-Reply-To: <25600@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#issuecomment-305344226
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check indentation and sort name

```diff
diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
index 6816c49033c..7c3ee456f25 100644
--- a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
@@ -1,30 +1,35 @@
-{ dpkg, fetchurl, lib, pkgs, stdenv, config
+{ config
+, stdenv
+, pkgs
+, fetchurl
+, dpkg
+, lib
+, gnome2
+, libgnome_keyring
+, desktop_file_utils
+, python2
+, nodejs
+, libnotify
 , alsaLib
 , atk
+, glib
+, pango
+, gdk_pixbuf
 , cairo
-, coreutils
-, cups
-, dbus
-, desktop_file_utils
-, expat
-, fontconfig
 , freetype
-, gcc-unwrapped
-, gdk_pixbuf
-, glib
-, gnome2
-, libgcrypt
-, libgnome_keyring
-, libnotify
-, makeWrapper
-, nodejs
-, nspr
+, fontconfig
+, dbus
 , nss
-, pango
-, python2
-, udev
+, nspr
+, cups
+, expat
 , wget
+, udev
 , xorg
+, libgcrypt
+, makeWrapper
+, gcc-unwrapped
+, coreutils
 }:
 
 stdenv.mkDerivation rec {
@@ -33,52 +38,48 @@ stdenv.mkDerivation rec {
    version = "2.0.31";
    subVersion = "e675deb";
 
-   src =
-   if stdenv.system == "x86_64-linux" then
-     fetchurl {
-       url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";
-       sha256 = "b036956174f998bd4a2662a1f59cb4a302465b3ed06c487de88ff2721e372f6e";
-     }
-   else
-     throw "NylasMail is not supported on ${stdenv.system}";
+   src = fetchurl {
+     url = "https://edgehill.s3-us-west-2.amazonaws.com/${version}-${subVersion}/linux-deb/x64/NylasMail.deb";
+     sha256 = "b036956174f998bd4a2662a1f59cb4a302465b3ed06c487de88ff2721e372f6e";
+   };
 
    # Build dependencies
    propagatedBuildInputs = [
+     gnome2.gtk
+     gnome2.GConf
+     libgnome_keyring
+     desktop_file_utils
+     python2
+     nodejs
+     libnotify
      alsaLib
      atk
+     glib
+     pango
+     gdk_pixbuf
      cairo
-     coreutils
-     cups
-     dbus
-     desktop_file_utils
-     expat
-     fontconfig
      freetype
-     gcc-unwrapped
-     gdk_pixbuf
-     glib
-     gnome2.GConf
-     gnome2.gtk
-     libgnome_keyring
-     libnotify
-     nodejs
-     nspr
+     fontconfig
+     dbus
      nss
-     pango
-     python2
-     udev
+     nspr
+     cups
+     expat
      wget
-     xorg.libX11
+     udev
+     gcc-unwrapped
+     coreutils
      xorg.libXScrnSaver
-     xorg.libXcomposite
+     xorg.libXi
+     xorg.libXtst
      xorg.libXcursor
      xorg.libXdamage
+     xorg.libXrandr
+     xorg.libXcomposite
      xorg.libXext
      xorg.libXfixes
-     xorg.libXi
-     xorg.libXrandr
      xorg.libXrender
-     xorg.libXtst
+     xorg.libX11
      xorg.libxkbfile
    ];
 
@@ -88,59 +89,50 @@ stdenv.mkDerivation rec {
    phases = [ "unpackPhase" ];
 
    unpackPhase = ''
-     mkdir -p $out
+    mkdir -p $out
 
-     ${dpkg}/bin/dpkg-deb -x $src unpacked
-     mv unpacked/usr/* $out/
+    ${dpkg}/bin/dpkg-deb -x $src unpacked
+    mv unpacked/usr/* $out/
 
-     # Fix path in desktop file
-     substituteInPlace $out/share/applications/nylas-mail.desktop \
-       --replace /usr/bin/nylas-mail $out/bin/nylas-mail
+    # Fix path in desktop file
+    substituteInPlace $out/share/applications/nylas-mail.desktop \
+        --replace /usr/bin/nylas-mail $out/bin/nylas-mail
 
      # Patch librariess
      noderp=$(patchelf --print-rpath $out/share/nylas-mail/libnode.so)
      patchelf --set-rpath $noderp:$out/lib:${stdenv.cc.cc.lib}/lib:${xorg.libxkbfile.out}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
-       $out/share/nylas-mail/libnode.so
+         $out/share/nylas-mail/libnode.so
 
      ffrp=$(patchelf --print-rpath $out/share/nylas-mail/libffmpeg.so)
      patchelf --set-rpath $ffrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
-       $out/share/nylas-mail/libffmpeg.so
+         $out/share/nylas-mail/libffmpeg.so
 
      # Patch binaries
      binrp=$(patchelf --print-rpath $out/share/nylas-mail/nylas)
      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-       --set-rpath $binrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
-       $out/share/nylas-mail/nylas
+         --set-rpath $binrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
+         $out/share/nylas-mail/nylas
 
-     wrapProgram $out/share/nylas-mail/nylas \
-       --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${pkgs.gnome3.libgnome_keyring}/lib";
+    wrapProgram $out/share/nylas-mail/nylas --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${pkgs.gnome3.libgnome_keyring}/lib";
 
-     # Fix path to bash so apm can install plugins.
-     substituteInPlace $out/share/nylas-mail/resources/apm/bin/apm \
-       --replace /bin/bash ${stdenv.shell}
+    # Fix path to bash so apm can install plugins.
+    substituteInPlace $out/share/nylas-mail/resources/apm/bin/apm \
+          --replace /bin/bash ${stdenv.shell}
 
-     wrapProgram $out/share/nylas-mail/resources/apm/bin/apm \
-       --set PATH "${coreutils}/bin"
-     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-       --set-rpath ${gcc-unwrapped.lib}/lib \
-         $out/share/nylas-mail/resources/apm/bin/node
+    wrapProgram $out/share/nylas-mail/resources/apm/bin/apm \
+        --set PATH "${coreutils}/bin"
+    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+             --set-rpath ${gcc-unwrapped.lib}/lib \
+        $out/share/nylas-mail/resources/apm/bin/node
    '';
 
    meta = with stdenv.lib; {
      description = "Open-source mail client built on the modern web with Electron, React, and Flux";
      longDescription = ''
-       Nylas Mail is an open-source mail client built on the modern web with Electron, React, and Flux. 
-       It is designed to be extensible, so it's easy to create new experiences and workflows around email. 
-
-       To run nylas-mail, an additional manual step is required. Make sure to have
-       services.gnome3.gnome-keyring.enable = true; 
-       in your configuration.nix before running nylas-mail. 
-
-       If you happen to miss this step, you should remove ~/.nylas-mail and "~/.config/Nylas Mail" for a blank setup".
+        Nylas Mail is an open-source mail client built on the modern web with Electron, React, and Flux. It is designed to be extensible, so it's easy to create new experiences and workflows around email. To run nylas-mail, an additional manual step is required. Make sure to have services.gnome3.gnome-keyring.enable = true; in your configuration.nix before running nylas-mail. If you happen to miss this step, you should remove ~/.nylas-mail and "~/.config/Nylas Mail" for a blank setup".
      '';
      license = licenses.gpl3;
      maintainers = with maintainers; [ johnramsden ];
      homepage = https://nylas.com;
-     platforms = [ "x86_64-linux" ];
    };
 }
```
