From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuv on darwin fails in sandbox
Date: Wed, 06 Nov 2019 21:22:12 +0000
Message-ID: <72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72938
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build Csound with darwin, it works with no-sandbox, but with sandbox it fails with the following message

```
 nix-build . -A csound --sandbox
these derivations will be built:
  /nix/store/8ppq3fn1kzm9dplanmir6x8zx3shy0iq-csound-6.13.0.drv
building '/nix/store/8ppq3fn1kzm9dplanmir6x8zx3shy0iq-csound-6.13.0.drv'...
unpacking sources
unpacking source archive /nix/store/g90lj6hc962l6cgc0913dzp0wlrd9ah7-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/ca22h96ag2fq0laa8v91vnv0pyy87sfc-cctools-binutils-darwin/bin/strip -DCMAKE_RANLIB=/nix/store/ca22h96ag2fq0laa8v91vnv0pyy87sfc-cctools-binutils-darwin/bin/ranlib -DCMAKE_AR=/nix/store/ca22h96ag2fq0laa8v91vnv0pyy87sfc-cctools-binutils-darwin/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0 -DBUILD_CSOUND_AC=0 -DJACK_HEADER=/nix/store/33krb0hjynmqrvwb25lsdbyx3g7q2sbr-libjack2-1.9.12/include/jack/jack.h -DBUILD_PYTHON_OPCODES=0 -UCS_FRAMEWORK_DEST -DCS_FRAMEWORK_DEST=/nix/store/x73vz79yjm9b4sv4vkll40hj6fasj05r-csound-6.13.0/Library/Frameworks
dyld: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/mchl5h7qsj8f9jikb2b2blb4jrhxbp7z-libuv-1.32.0/lib/libuv.1.dylib
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/cl95rnpzkf8q2lciy219v8wpa7f7wq24-cmake-3.15.1/nix-support/setup-hook: line 15: 45054 Abort trap: 6           cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
builder for '/nix/store/8ppq3fn1kzm9dplanmir6x8zx3shy0iq-csound-6.13.0.drv' failed with exit code 134
error: build of '/nix/store/8ppq3fn1kzm9dplanmir6x8zx3shy0iq-csound-6.13.0.drv' failed
```

**To Reproduce**

here's my current derivation

```nix
{ stdenv, fetchFromGitHub, cmake, libsndfile, libsamplerate, flex, bison, boost, gettext,
  Accelerate, AudioUnit, Cocoa, CoreAudio, CoreFoundation, CoreGraphics, CoreMIDI
, alsaLib ? null
, libpulseaudio ? null
, libjack2 ? null
, liblo ? null
, ladspa-sdk ? null
, fluidsynth ? null
# , gmm ? null  # opcodes don't build with gmm 5.1
, eigen ? null
, curl ? null
, tcltk ? null
, fltk ? null
}:

stdenv.mkDerivation rec {
  pname = "csound";
  # When updating, please check if https://github.com/csound/csound/issues/1078
  # has been fixed in the new version so we can use the normal fluidsynth
  # version and remove fluidsynth 1.x from nixpkgs again.
  version = "6.13.0";

  enableParallelBuilding = true;

  hardeningDisable = [ "format" ];

  src = fetchFromGitHub {
    owner = "csound";
    repo = "csound";
    rev = version;
    sha256 = "14822ybqyp31z18gky2y9zadr9dkbhabg97y139py73w7v3af1bh";
  };

  cmakeFlags = [ "-DBUILD_CSOUND_AC=0" ] # fails to find Score.hpp
               ++ stdenv.lib.optional (libjack2 != null) "-DJACK_HEADER=${libjack2}/include/jack/jack.h"
               ++ stdenv.lib.optionals stdenv.isDarwin [
                 "-DBUILD_PYTHON_OPCODES=0"
                 "-UCS_FRAMEWORK_DEST"
                 "-DCS_FRAMEWORK_DEST=${placeholder "out"}/Library/Frameworks"
               ];

  nativeBuildInputs = [ cmake flex bison gettext ];
  buildInputs = [ libsndfile libsamplerate boost ] ++
                stdenv.lib.optionals stdenv.isDarwin [
                  Accelerate AudioUnit Cocoa CoreAudio
                  CoreFoundation CoreGraphics CoreMIDI
                ] ++
                builtins.filter (optional: optional != null) [
                  liblo libjack2 fluidsynth eigen
                  curl tcltk fltk
                ] ++
                stdenv.lib.optionals stdenv.isLinux
                  (builtins.filter (optional: optional != null) [
                    alsaLib ladspa-sdk libpulseaudio
               ]);

  meta = with stdenv.lib; {
    description = "Sound design, audio synthesis, and signal processing system, providing facilities for music composition and performance on all major operating systems and platforms";
    homepage = http://www.csounds.com/;
    license = licenses.gpl2;
    maintainers = [maintainers.marcweber];
    platforms = platforms.unix;
  };
}
```

@cstrahan 
@MarcWeber

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72938
