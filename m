From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Tue, 08 Aug 2017 09:42:28 +0000
Message-ID: <27657.c320906212@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-320906212
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I run the build with NIX_DEBUG=1 it works, but I've found some weird output (note the multiple : after -rpath)

This is used by cmake to edit rpath:
```cmake
  foreach(file
      "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/libKF5IdleTime.so.5.36.0"
      "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/libKF5IdleTime.so.5"
      "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/libKF5IdleTime.so"
      )
    if(EXISTS "${file}" AND
       NOT IS_SYMLINK "${file}")
      file(RPATH_CHANGE
           FILE "${file}"
           OLD_RPATH "::::::::::::::::::::"
           NEW_RPATH "/var/empty/local/lib")
      if(CMAKE_INSTALL_DO_STRIP)
        execute_process(COMMAND "/nix/store/d8dsyi10qz3dg7vlnrf2k44bs2yk0945-binutils-2.29/bin/strip" "${file}")
      endif()
    endif()
  endforeach()
```
https://gitlab.kitware.com/cmake/cmake/blob/b17b6dbb/Source/cmInstallTargetGenerator.cxx#L745
https://gitlab.kitware.com/cmake/cmake/blob/b17b6dbb/Source/cmComputeLinkInformation.cxx#L1842
