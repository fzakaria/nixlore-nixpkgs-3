From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libopenshot-audio: does not install [SOLVED]
Date: Wed, 15 Jan 2020 08:18:22 +0000
Message-ID: <77736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77736
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On nixos-unstable at 7184df6beb88c4f5f3186e5b73d5437a3461ceaf, I cannot install libopenshot-audio.

Bisecting the commits from https://channels.nix.gsc.io/nixos-unstable/history it seems b0bbacb52134a7e731e549f4c0a7a2a39ca6b481 was still OK but  e0470e11c7a02f9e6e70f5ec5e1d9470c742b396 wasn't.

**To Reproduce**
`nix-shell -p libsForQt5.libopenshot`

**Expected behavior**
libopenshot-audio would be copied from Hydra

**Actual behavior**
libopenshot-audio is being compiled, which fails:
```
these derivations will be built:
  /nix/store/49b9c54gry4qld799mavii5wmn4x2ysy-libopenshot-audio-0.1.8.drv
building '/nix/store/49b9c54gry4qld799mavii5wmn4x2ysy-libopenshot-audio-0.1.8.drv'...
unpacking sources
unpacking source archive /nix/store/5pvs876csas4ckkvn1f1fn729ksl8fjc-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xnayycnbwl4j20iq93ny8ngjjmxdns3y-libopenshot-audio-0.1.8
--------------------------------------------------------------
Determining Version Number (from Version.h file)
--> MAJOR Version: 0
--> MINOR Version: 1
--> BUILD Version: 8
--> SO/API/ABI Version: 6
--> VERSION: 0.1.8

CMake Warning (dev) at CMakeLists.txt:61 (project):
  Policy CMP0048 is not set: project() command manages VERSION variables.
  Run "cmake --help-policy CMP0048" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The following variable(s) would be set to empty:

    PROJECT_VERSION
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 9.2.0
-- The CXX compiler identification is GNU 9.2.0
-- Check for working C compiler: /nix/store/a9hbzlkdfvpr4r8mjwcxcda9smjp5v1i-gcc-wrapper-9.2.0/bin/gcc
-- Check for working C compiler: /nix/store/a9hbzlkdfvpr4r8mjwcxcda9smjp5v1i-gcc-wrapper-9.2.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/a9hbzlkdfvpr4r8mjwcxcda9smjp5v1i-gcc-wrapper-9.2.0/bin/g++
-- Check for working CXX compiler: /nix/store/a9hbzlkdfvpr4r8mjwcxcda9smjp5v1i-gcc-wrapper-9.2.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
--------------------------------------------------------------
---- Generating build files for openshot-audio (0.1.8)
--------------------------------------------------------------
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Found X11: /nix/store/bcykr9p481ar8fk384xn2gn8nmi41bpb-xorgproto-2019.1/include
-- Looking for XOpenDisplay in /nix/store/w8an2bl1ahwr3m4csmpsxppf34gi4wv2-libX11-1.6.8/lib/libX11.so;/nix/store/b9qrzlvl5az34r4z4znl7f906via103b-libXext-1.3.4/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/w8an2bl1ahwr3m4csmpsxppf34gi4wv2-libX11-1.6.8/lib/libX11.so;/nix/store/b9qrzlvl5az34r4z4znl7f906via103b-libXext-1.3.4/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Found Doxygen: /nix/store/yhshyfnfhdz8pmkz6rk24c800vg7xljg-doxygen-1.8.15/bin/doxygen (found version "1.8.15") found components: doxygen missing components: dot
-- Found DOXYFILE_IN: /build/source/Doxyfile.in
CMake Warning (dev) at cmake/Modules/UseDoxygen.cmake:137 (get_target_property):
  Policy CMP0045 is not set: Error on non-existent target in
  get_target_property.  Run "cmake --help-policy CMP0045" for policy details.
  Use the cmake_policy command to set the policy and suppress this warning.

  get_target_property() called with non-existent target "doc".
Call Stack (most recent call first):
  CMakeLists.txt:192 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j16 -l16 SHELL=/nix/store/86ap9r7vjvcy44kskgms1yc1wxdsiq2z-bash-4.4-p23/bin/bash
Scanning dependencies of target openshot-audio
[  7%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_audio_basics/juce_audio_basics.cpp.o
[ 15%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_audio_devices/juce_audio_devices.cpp.o
[ 23%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_audio_formats/juce_audio_formats.cpp.o
[ 30%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp.o
[ 38%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_core/juce_core.cpp.o
[ 46%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_events/juce_events.cpp.o
[ 53%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp.o
[ 61%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_data_structures/juce_data_structures.cpp.o
[ 69%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp.o
[ 76%] Building CXX object CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp.o
In file included from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp:39:
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getAlpha()':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:113:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[3]' to 'juce::uint8&' {aka 'unsigned char&'}
  113 |     forcedinline uint8& getAlpha() noexcept           { return comps [indexA]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getRed()':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:114:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[2]' to 'juce::uint8&' {aka 'unsigned char&'}
  114 |     forcedinline uint8& getRed() noexcept             { return comps [indexR]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getGreen()':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:115:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[1]' to 'juce::uint8&' {aka 'unsigned char&'}
  115 |     forcedinline uint8& getGreen() noexcept           { return comps [indexG]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getBlue()':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:116:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[0]' to 'juce::uint8&' {aka 'unsigned char&'}
  116 |     forcedinline uint8& getBlue() noexcept            { return comps [indexB]; }
      |                                                                ~~~~~~~~~~~~~^
In file included from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp:39:
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getAlpha()':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:113:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[3]' to 'juce::uint8&' {aka 'unsigned char&'}
  113 |     forcedinline uint8& getAlpha() noexcept           { return comps [indexA]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getRed()':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:114:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[2]' to 'juce::uint8&' {aka 'unsigned char&'}
  114 |     forcedinline uint8& getRed() noexcept             { return comps [indexR]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getGreen()':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:115:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[1]' to 'juce::uint8&' {aka 'unsigned char&'}
  115 |     forcedinline uint8& getGreen() noexcept           { return comps [indexG]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getBlue()':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:116:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[0]' to 'juce::uint8&' {aka 'unsigned char&'}
  116 |     forcedinline uint8& getBlue() noexcept            { return comps [indexB]; }
      |                                                                ~~~~~~~~~~~~~^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp:41:
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getAlpha()':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:113:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[3]' to 'juce::uint8&' {aka 'unsigned char&'}
  113 |     forcedinline uint8& getAlpha() noexcept           { return comps [indexA]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getRed()':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:114:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[2]' to 'juce::uint8&' {aka 'unsigned char&'}
  114 |     forcedinline uint8& getRed() noexcept             { return comps [indexR]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getGreen()':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:115:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[1]' to 'juce::uint8&' {aka 'unsigned char&'}
  115 |     forcedinline uint8& getGreen() noexcept           { return comps [indexG]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getBlue()':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:116:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[0]' to 'juce::uint8&' {aka 'unsigned char&'}
  116 |     forcedinline uint8& getBlue() noexcept            { return comps [indexB]; }
      |                                                                ~~~~~~~~~~~~~^
In file included from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp:39:
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getAlpha()':
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:113:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[3]' to 'juce::uint8&' {aka 'unsigned char&'}
  113 |     forcedinline uint8& getAlpha() noexcept           { return comps [indexA]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getRed()':
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:114:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[2]' to 'juce::uint8&' {aka 'unsigned char&'}
  114 |     forcedinline uint8& getRed() noexcept             { return comps [indexR]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getGreen()':
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:115:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[1]' to 'juce::uint8&' {aka 'unsigned char&'}
  115 |     forcedinline uint8& getGreen() noexcept           { return comps [indexG]; }
      |                                                                ~~~~~~~~~~~~~^
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h: In member function 'juce::uint8& juce::PixelARGB::getBlue()':
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:116:77: error: cannot bind packed field '((juce::PixelARGB*)this)->juce::PixelARGB::<anonymous>.juce::PixelARGB::<unnamed union>::comps[0]' to 'juce::uint8&' {aka 'unsigned char&'}
  116 |     forcedinline uint8& getBlue() noexcept            { return comps [indexB]; }
      |                                                                ~~~~~~~~~~~~~^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp:39:
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, true>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1513:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp:39:
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
In file included from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp:39:
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]':
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, false>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1518:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp:39:
/build/source/JuceLibraryCode/modules/juce_gui_extra/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
make[2]: *** [CMakeFiles/openshot-audio.dir/build.make:180: CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_gui_extra/juce_gui_extra.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp:39:
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, true>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1513:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp:39:
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
In file included from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp:39:
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]':
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, false>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1518:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp:39:
/build/source/JuceLibraryCode/modules/juce_audio_processors/../juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
make[2]: *** [CMakeFiles/openshot-audio.dir/build.make:102: CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_audio_processors/juce_audio_processors.cpp.o] Error 1
In file included from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp:39:
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]':
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, true>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1513:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp:39:
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
In file included from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp:39:
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]':
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, false>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1518:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp:39:
/build/source/JuceLibraryCode/modules/juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
make[2]: *** [CMakeFiles/openshot-audio.dir/build.make:154: CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_graphics/juce_graphics.cpp.o] Error 1
In file included from /build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp:41:
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = true]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, true>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1513:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp:41:
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
In file included from /build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/juce_graphics.h:104,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp:41:
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h: In instantiation of 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::replaceLine(juce::PixelRGB*, juce::PixelARGB, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]':
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:636:17:   required from 'void juce::RenderingHelpers::EdgeTableFillers::SolidColour<PixelType, replaceExisting>::handleEdgeTableLineFull(int, int) const [with PixelType = juce::PixelRGB; bool replaceExisting = false]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1889:29:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::SubRectangleIterator::iterate(Renderer&) const [with Renderer = juce::RenderingHelpers::EdgeTableFillers::SolidColour<juce::PixelRGB, false>; SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1518:13:   required from 'void juce::RenderingHelpers::EdgeTableFillers::renderSolidFill(Iterator&, const juce::Image::BitmapData&, juce::PixelARGB, bool, DestPixelType*) [with Iterator = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator; DestPixelType = juce::PixelRGB]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:2549:67:   required from 'void juce::RenderingHelpers::SoftwareRendererSavedState::fillWithSolidColour(IteratorType&, juce::PixelARGB, bool) const [with IteratorType = juce::RenderingHelpers::ClipRegions<juce::RenderingHelpers::SoftwareRendererSavedState>::RectangleListRegion::SubRectangleIterator]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1814:13:   required from 'void juce::RenderingHelpers::ClipRegions<SavedStateType>::RectangleListRegion::fillRectWithColour(SavedStateType&, const juce::Rectangle<int>&, juce::PixelARGB, bool) const [with SavedStateType = juce::RenderingHelpers::SoftwareRendererSavedState]'
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:1811:14:   required from here
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/native/juce_RenderingHelpers.h:681:34: warning: converting a packed 'juce::PixelRGB' pointer (alignment 1) to a 'int' pointer (alignment 4) may result in an unaligned pointer value [-Waddress-of-packed-member]
  681 |                             int* d = reinterpret_cast<int*> (dest);
      |                                  ^
In file included from /build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/juce_graphics.h:82,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.h:28,
                 from /build/source/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp:41:
/build/source/JuceLibraryCode/modules/juce_gui_basics/../juce_graphics/colour/juce_PixelFormats.h:361:17: note: defined here
  361 | class JUCE_API  PixelRGB
      |                 ^~~~~~~~
make[2]: *** [CMakeFiles/openshot-audio.dir/build.make:167: CMakeFiles/openshot-audio.dir/JuceLibraryCode/modules/juce_gui_basics/juce_gui_basics.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:98: CMakeFiles/openshot-audio.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/49b9c54gry4qld799mavii5wmn4x2ysy-libopenshot-audio-0.1.8.drv' failed with exit code 2
error: build of '/nix/store/49b9c54gry4qld799mavii5wmn4x2ysy-libopenshot-audio-0.1.8.drv' failed
```
**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.10, NixOS, 20.03.git.ce88f46 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77736
