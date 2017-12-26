From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Tue, 26 Dec 2017 15:53:45 +0000
Message-ID: <29558.c353982826@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-353982826
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see that modules were packaged separately so I ended up reverting some of my previous work but there are still improvements.

My current trouble here is that cmake doesn't seem to find qt5, looking at past issues, it seems a bit complicated, any idea  ?
```

 -- Found Fcitx: 4.2.9.5 (Required is at least version "4.2.8") 
-- Checking for module 'iso-codes'
--   Found iso-codes, version 3.74
-- Checking for module 'fcitx'
--   Found fcitx, version 4.2.9.5
-- Checking for module 'fcitx-config'
-- Found GLIB2: /nix/store/7flnldfwi608ymfzicz7mr5hijbxn0vm-glib-2.54.2/lib/libglib-2.0.so  
-- Checking for module 'libpinyin>=2.1.0'
--   Found fcitx-config, version 4.2.9.5
--   Found libpinyin, version 2.1.0
-- Checking for module 'fcitx-utils'
--   Found fcitx-utils, version 4.2.9.5
-- Detecting CXX compile features - done
-- Performing Test SUPPORT_CXX11
-- fcitx4-config found /nix/store/8hnxy5bg9mln85z18m84r4jc73nl2iiv-fcitx-4.2.9.5/bin/fcitx4-config
-- Found Libpinyin: /nix/store/4bginh43czl642dwdckkvqgg9b50zd4b-libpinyin-2.1.0/lib/libpinyin.so  
-- Found Fcitx: 4.2.9.5 (Required is at least version "4.2.8") 
-- Found D-Bus: /nix/store/qw5h6wy0bm2xid11kmmpxx2m8cz94699-dbus-1.10.24-lib/lib/libdbus-1.so
-- Adding Fcitx Addon libpinyin
XMLLINT not set and xmllint not found in path; skipping xml preprocessing.
INFO: Done
building
-- Performing Test SUPPORT_CXX11 - Success
INFO: Running: ninja -C out_linux/Release mozc_server mozc_tool fcitx-mozc
CMake Error at dictmanager/CMakeLists.txt:18 (find_package):
  By not providing "FindQt5.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt5", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt5" (requested
  version 5.7) with any of the following names:

    Qt5Config.cmake
    qt5-config.cmake

  Add the installation prefix of "Qt5" to CMAKE_PREFIX_PATH or set "Qt5_DIR"
  to a directory containing one of the above files.  If "Qt5" provides a
  separate development package or SDK, be sure it has been installed.


ninja: Entering directory `out_linux/Release'
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-fcitx-libpinyin-0.5.3.drv-0/fcitx-libpinyin-0.5.3/build/CMakeFiles/CMakeOutput.log".
-- Found PkgConfig: /nix/store/s6a6y1inlas284np8khb5gc5qrl4w7b9-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2") 
builder for ‘/nix/store/cx94yvc6icwrfr5d8yc3khwgdpg4v1bm-fcitx-libpinyin-0.5.3.drv’ failed with exit code 1
```
@ericsagnes
