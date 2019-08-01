From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (WIP) Package Gnome-Pie
Date: Thu, 01 Aug 2019 18:01:27 +0000
Message-ID: <65737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65737
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon loading is quite broken for the application switcher per https://github.com/Simmesimme/Gnome-Pie/issues/170
```nix
#TODO some kind of assert for the bamf service if useBamf is true?
{ stdenv
, lib
, fetchFromGitHub
, wrapGAppsHook

, useBamf ? false #TODO

, pkgconfig
, cmake
, vala
, gnome3
, gnome-menus
, xorg
, libwnck3
, libarchive
, bamf
, libxml2
, libgee
, libappindicator
, gtk3
, cairo
#, glib
}:
  stdenv.mkDerivation {
    pname = "gnome-pie";
    version = "0.7.2";

    # TODO why is this broken
    # nix-shell -p nix-prefetch-github --run "nix-prefetch-github --rev refs/tags/v0.7.2 Simmesimme Gnome-Pie > gnome-pie.json"
    #src = fetchFromGitHub (lib.importJSON ./gnome-pie.json);
    src = fetchFromGitHub {
      owner = "Simmesimme";
      repo = "Gnome-Pie";
      rev = "refs/tags/v0.7.2";
      sha256 = "048im563qmizgwaj8z71nl6ppsfmp5wqyw4bbv5p6314nanhqqpp";
      };

    # TODO this just copies some functionality from make.sh
    # add hash check or something on make.sh to make sure behavior hasn't changed
    preConfigure = ''
      patchShebangs .
     ./resources/locale/compile-po.sh #hacking in what make.sh does
     '';

    #TODO fix this upstream
    postInstall = ''
      cp -rpf ../resources $out/bin/
      '';

    nativeBuildInputs = [ pkgconfig cmake vala wrapGAppsHook libxml2 ];

    buildInputs = [
      gnome-menus libwnck3 libarchive libgee libappindicator gtk3 libXtst
      ] ++ (lib.optional useBamf bamf);
    }
```


There is also some weirdness in the build output.
A bunch of spam about missing things that don't actually seem to break the build, such as:
```
Package libpcre was not found in the pkg-config search path.                                                                                                                            
Perhaps you should add the directory containing `libpcre.pc'                                                                                                                                              
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'glib-2.0', not found
```
and 
```
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65737
