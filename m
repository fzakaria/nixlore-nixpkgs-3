From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 20 Mar 2020 15:16:52 +0000
Message-ID: <82939.c601753033@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-601753033
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I suppose I got all the dependencies updated and added. At least they all build up to liblinphone. Now, just linphone (i.e., linphone-desktop) remains. That's probably quite a beast.. With the current state I'm getting the following error:

```
these derivations will be built:
  /nix/store/qw7av2y7f0iafmgbjgj9vzqhxkw1qx2j-linphone-desktop-4.1.1.drv
building '/nix/store/qw7av2y7f0iafmgbjgj9vzqhxkw1qx2j-linphone-desktop-4.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/9iw7hd3sh6a76r532xvhlqyjwd1g98mp-linphone-desktop-4.1.1.tar.gz
source root is linphone-desktop-4.1.1
setting SOURCE_DATE_EPOCH to timestamp 1500642153 of file linphone-desktop-4.1.1/ui/views/App/Styles/qmldir
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/g1mb2a3r1pxhhwlkj6y13cx2b7lkv6ji-linphone-desktop-4.1.1 -DCMAKE_BUILD_TYPE=Release
-- The C compiler identification is GNU 9.2.0
-- The CXX compiler identification is GNU 9.2.0
-- Check for working C compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/gcc
-- Check for working C compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/g++
-- Check for working CXX compiler: /nix/store/35hd6lq59a4926n6c0rfra8dffkrp2pg-gcc-wrapper-9.2.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test SUGGEST_OVERRIDE
-- Performing Test SUGGEST_OVERRIDE - Success
CMake Error at CMakeLists.txt:99 (find_package):
  By not providing "FindLinphone.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Linphone",
  but CMake did not find one.

  Could not find a package configuration file provided by "Linphone" with any
  of the following names:

    LinphoneConfig.cmake
    linphone-config.cmake

  Add the installation prefix of "Linphone" to CMAKE_PREFIX_PATH or set
  "Linphone_DIR" to a directory containing one of the above files.  If
  "Linphone" provides a separate development package or SDK, be sure it has
  been installed.


-- Configuring incomplete, errors occurred!
See also "/build/linphone-desktop-4.1.1/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/qw7av2y7f0iafmgbjgj9vzqhxkw1qx2j-linphone-desktop-4.1.1.drv' failed with exit code 1
error: build of '/nix/store/qw7av2y7f0iafmgbjgj9vzqhxkw1qx2j-linphone-desktop-4.1.1.drv' failed
```

Perhaps the default CMake build in nixpkgs doesn't work here and I should use these steps: https://gitlab.linphone.org/BC/public/linphone-desktop#building

Not quite sure how to do it.. Any ideas appreciated! :slightly_smiling_face:
