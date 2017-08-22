From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Tue, 22 Aug 2017 00:17:33 +0000
Message-ID: <28444.c323884624@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-323884624
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks very nice to me! Few comments though: does this one other package benefit/get broken from this setup-hook:
````
pkgs/applications/video/pitivi/default.nix:, which, meson, ninja
pkgs/applications/video/pitivi/default.nix:    buildInputs = [ which meson ninja pkgconfig gobjectIntrospection ]
````
What about these using ninja (without meson)?:
````

pkgs/applications/audio/i-score/default.nix:  ninja,
pkgs/applications/audio/i-score/default.nix:    ninja
pkgs/applications/audio/i-score/default.nix:    ninja
pkgs/applications/graphics/ao/default.nix:{stdenv, fetchgit, cmake, ninja, boost, libpng, glfw3, epoxy, guile, pkgconfig
pkgs/applications/graphics/ao/default.nix:    cmake ninja boost libpng glfw3 epoxy guile pkgconfig mesa libX11 
pkgs/applications/graphics/ao/default.nix:  buildPhase = "ninja";
pkgs/applications/graphics/ao/default.nix:    ninja install
pkgs/applications/misc/llpp/default.nix:{ stdenv, lib, makeWrapper, fetchgit, pkgconfig, ninja, ocaml, findlib, mupdf
pkgs/applications/misc/llpp/default.nix:  nativeBuildInputs = [ pkgconfig makeWrapper ninja ];
pkgs/applications/networking/browsers/chromium/common.nix:{ stdenv, ninja, which, nodejs, fetchurl, gnutar
pkgs/applications/networking/browsers/chromium/common.nix:      ninja which python2Packages.python perl pkgconfig
pkgs/applications/networking/browsers/chromium/common.nix:        ninja -C "${buildPath}"  \
pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix:, dbus_glib, gtk2, gtk3, libexif, libpulseaudio, libXScrnSaver, ninja, nss
pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix:    dbus_glib gtk2 gtk3 libexif libpulseaudio libXScrnSaver ninja nss pciutils pkgconfig
pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix:    ninja -C out/Release -v libffmpeg.so
pkgs/applications/science/logic/lean2/default.nix:, gperftools, ninja, makeWrapper }:
pkgs/applications/science/logic/lean2/default.nix:  buildInputs = [ gmp mpfr cmake python gperftools ninja makeWrapper ];
pkgs/applications/science/logic/lean2/default.nix:    wrapProgram $out/bin/linja --prefix PATH : $out/bin:${ninja}/bin
pkgs/development/compilers/swift/default.nix:, ninja
pkgs/development/compilers/swift/default.nix:    ninja
pkgs/development/libraries/audio/jamomacore/default.nix:{ stdenv, fetchFromGitHub, pkgconfig, alsaLib, portaudio, portmidi, libsndfile, cmake, libxml2,  ninja }:
pkgs/development/libraries/audio/jamomacore/default.nix:  buildInputs = [ pkgconfig alsaLib portaudio portmidi libsndfile cmake libxml2  ninja ];
pkgs/development/libraries/qt-5/5.9/qtwebengine/default.nix:, bison, coreutils, flex, git, gperf, ninja, pkgconfig, python2, which
pkgs/development/libraries/qt-5/5.9/qtwebengine/default.nix:    bison coreutils flex git gperf ninja pkgconfig python2 which
pkgs/development/tools/xcbuild/default.nix:{ stdenv, cmake, fetchFromGitHub, zlib, libxml2, libpng, CoreServices, CoreGraphics, ImageIO, ninja }:
pkgs/development/tools/xcbuild/default.nix:  buildInputs = [ cmake zlib libxml2 libpng ninja ]
pkgs/os-specific/darwin/swift-corefoundation/default.nix:{ stdenv, fetchFromGitHub, python, ninja, libxml2 }:
pkgs/os-specific/darwin/swift-corefoundation/default.nix:  buildInputs = [ ninja python libxml2 ];
pkgs/os-specific/darwin/swift-corefoundation/default.nix:    ninja
pkgs/tools/inputmethods/fcitx-engines/fcitx-mozc/default.nix:{ clangStdenv, fetchFromGitHub, fetchurl, fetchpatch, gyp, which, ninja,
pkgs/tools/inputmethods/fcitx-engines/fcitx-mozc/default.nix:  nativeBuildInputs = [ gyp which ninja python pkgconfig ];
pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix:{ clangStdenv, fetchFromGitHub, which, ninja, python, gyp, pkgconfig, protobuf
pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix:  nativeBuildInputs = [ which ninja python gyp pkgconfig ];
pkgs/tools/system/illum/default.nix:{ stdenv, fetchgit, pkgconfig, ninja, libevdev, libev }:
pkgs/tools/system/illum/default.nix:  buildInputs = [ pkgconfig ninja libevdev libev ];
pkgs/tools/system/illum/default.nix:    ninja
````
