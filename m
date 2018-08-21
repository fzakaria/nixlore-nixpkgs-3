From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-jupyter-1.0.0 fails to install on Mac
Date: Tue, 21 Aug 2018 00:47:35 +0000
Message-ID: <38840.c414511863@nixpkgs.nixlore.dev>
In-Reply-To: <38840@nixpkgs.nixlore.dev>
References: <38840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38840#issuecomment-414511863
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another botch
```nix
with import <nixpkgs> {};

let pyenv = python36.withPackages (ps: with ps; [
   jupyter
   ]);
in
stdenv.mkDerivation rec {
  name = "python-env";
  env = pyenv.env;

  shellHook = ''
  echo "using python: ${pyenv.name}"
  '';
}
```
```gcc
./third_party/breakpad/breakpad/src/processor/microdump_stackwalk_test: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
./third_party/breakpad/breakpad/src/processor/minidump_dump_test: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
-- Performing Test Qt5Quick_PRIVATE_HEADER_FOUND - Success
CMake Error at Source/cmake/OptionsQt.cmake:739 (find_package):
  Could not find a package configuration file provided by "Qt5Multimedia"
  (requested version 5.2.0) with any of the following names:

    Qt5MultimediaConfig.cmake
    qt5multimedia-config.cmake

  Add the installation prefix of "Qt5Multimedia" to CMAKE_PREFIX_PATH or set
  "Qt5Multimedia_DIR" to a directory containing one of the above files.  If
  "Qt5Multimedia" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
./third_party/breakpad/breakpad/src/build/gyp_breakpad: interpreter directive changed from "/usr/bin/env python" to "/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin/python"
builder for '/nix/store/z6xdvpp1iz9ighsgcmxpzichyyw2xinq-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/lpams3rakqnb99g31xbl4mcmk2gl02j7-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gcr4k1izzzrq75lb2dyfvfnwqqx6a25b-python3-3.6.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iyk2iqr0m08qcv12qib9wx6kakqc0ddy-interactive-python3-3.6.6-environment.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iyk2iqr0m08qcv12qib9wx6kakqc0ddy-interactive-python3-3.6.6-environment.drv' failed
```
