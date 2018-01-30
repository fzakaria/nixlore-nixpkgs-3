From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Tue, 30 Jan 2018 07:35:12 +0000
Message-ID: <31876.c361501549@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#issuecomment-361501549
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building avogradro fails with `build-use-sandbox`  enabled (cmake tries to download yaehmop):
```
-- Found Qt4: /nix/store/f2zybni1b4yy2hb8cz412i2242i46y5f-qt-4.8.7/bin/qmake (found suitable version "4.8.7", minimum required i 
CMake Warning (dev) at libavogadro/src/extensions/yaehmop/CMakeLists.txt:21:
  Syntax Warning in cmake code at column 29

  Argument not separated from preceding token by whitespace.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Downloading Yaehmop executable from https://github.com/psavery/yaehmop/releases/download/3.0.2/linux64-yaehmop.tgz
CMake Error at libavogadro/src/extensions/yaehmop/CMakeLists.txt:59 (file):
  file DOWNLOAD HASH mismatch

    for file: [/tmp/nix-build-avogadro-1.2.drv-0/source/build/bin/yaehmop.tgz]
      expected hash: [e878e96ea891d843ddb539b36da67117]
        actual hash: [d41d8cd98f00b204e9800998ecf8427e]
             status: [6;"Couldn't resolve host name"]



gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -D_PYMOL_LIBPNG -D_PYMOL_INLINE -D3
-- Linking in static plugins: bsdyengine;navigatetool;elementcolor
contrib/uiuc/plugins/molfile_plugin/src/dlpolyplugin.c: In function 'read_dlpoly_config_structure':
contrib/uiuc/plugins/molfile_plugin/src/dlpolyplugin.c:292:3: warning: this 'if' clause does not guard... [-Wmisleading-indentat]
   if (NULL == fgets(fbuffer, 1024, data->file))
   ^~
contrib/uiuc/plugins/molfile_plugin/src/dlpolyplugin.c:295:5: note: ...this statement, but the latter is misleadingly indented a'
     if (NULL == fgets(fbuffer, 1024, data->file))
     ^~
-- Found Doxygen: /nix/store/148n7shgrbfg0h6c0rmgdlsijixjdw4b-doxygen-1.8.11/bin/doxygen (found version "1.8.11") found component
g++ -std=c++0x -fPIC -D_PYMOL_LIBPNG -D_PYMOL_INLINE -D_PYMOL_VMD_PLUGINS -D_HAVE_LIBXML -DMMTF_MSGPACK_USE_CPP11 -D_PYMOL_FREET3
-- docbook tools not found, doc targets disabled
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-avogadro-1.2.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-avogadro-1.2.drv-0/source/build/CMakeFiles/CMakeError.log".
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -D_PYMOL_LIBPNG -D_PYMOL_INLINE -D3
builder for ‘/nix/store/ak5giry0khs61x7dl1dwhfkvlm0qys46-avogadro-1.2.drv’ failed with exit code 1
error: build of ‘/nix/store/ak5giry0khs61x7dl1dwhfkvlm0qys46-avogadro-1.2.drv’ failed
The invocation of "nix-build -A jmol -A avogadro -A pymol /home/markus/.nox/nixpkgs" failed
```
