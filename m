From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender doesn't work
Date: Sat, 16 Aug 2014 13:29:14 +0000
Message-ID: <3628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3628
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `http://nixos.org/channels/nixos-unstable nixos`

```
nix-env -i blender  
```

Nix is version 1.7. It tries to install `blender-2.71'. 
should install without any issues, but instead it outputs the following. 

```
-- Could NOT find OpenGL (missing:  OPENGL_gl_LIBRARY OPENGL_INCLUDE_DIR) 
-- OPENGL_FOUND=FALSE USE_OPENGL=ON
-- OpenColorIO enabled
-- Found unsuitable Qt version "" from NOTFOUND
-- No Qt4 -- skipping components that need Qt4.
-- GLEW not found
-- Field3d will not be used
-- Could NOT find OpenJpeg (missing:  OPENJPEG_INCLUDE_DIR OPENJPEG_OPENJPEG_LIBRARIES) 
-- WebP library not found
-- OpenCV library not found
-- Could NOT find Freetype (missing:  FREETYPE_LIBRARY FREETYPE_INCLUDE_DIRS) 
-- Freetype library not found
-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing:  OPENSSL_LIBRARIES OPENSSL_INCLUDE_DIR) 
-- Skipping OpenSSL support
-- Could NOT find GIF (missing:  GIF_LIBRARY GIF_INCLUDE_DIR) 
-- Found ZLIB: /nix/store/f4bdwg7apyzifz8zqf75xfm4ix3yd75f-zlib-1.2.8/lib/libz.so (found version "1.2.8") 
-- Found PNG: /nix/store/p50wp9vf110gyk3sd370zb0j4fl4kmaq-libpng-1.6.12/lib/libpng.so (found version "1.6.12") 
-- Found JPEG: /nix/store/plrwmldv9574n0v9cdpag39pwaj8pfiy-libjpeg-turbo-1.3.1/lib/libjpeg.so  
-- Found TIFF: /nix/store/f0zi22cakl2v8iw7izj0i9pd69l1k8p8-libtiff-4.0.3/lib/libtiff.so (found version "4.0.3") 
-- Field3D plugin will not be built
-- GIF plugin will not be built
-- Jpeg-2000 plugin will not be built
-- WebP plugin will not be built
-- Linking OpenColorIO /nix/store/rqm74d4kgxmd5y543hq13c66lxvcymfg-ocio-1.0.9/lib/libOpenColorIO.so
-- Setting SOVERSION to: 1.3
-- 

   WARNING: No QT/OpenGL -- 'iv' will not be built!

CMake Error at /nix/store/cxkpc8vafjqc5k7kbxbx40ya1afdkvb7-cmake-2.8.12.2/share/cmake-2.8/Modules/FindPackageHandleStandardArgs.cmake:108 (message):
  Could NOT find PythonLibs (missing: PYTHON_LIBRARIES PYTHON_INCLUDE_DIRS)
  (Required is at least version "2.6")
Call Stack (most recent call first):
  /nix/store/cxkpc8vafjqc5k7kbxbx40ya1afdkvb7-cmake-2.8.12.2/share/cmake-2.8/Modules/FindPackageHandleStandardArgs.cmake:315 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/cxkpc8vafjqc5k7kbxbx40ya1afdkvb7-cmake-2.8.12.2/share/cmake-2.8/Modules/FindPythonLibs.cmake:186 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  src/python/CMakeLists.txt:2 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-oiio-1.3.12.drv-0/oiio-Release-1.3.12/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-oiio-1.3.12.drv-0/oiio-Release-1.3.12/build/CMakeFiles/CMakeError.log".
builder for `/nix/store/7gbqp6pqiv4z2kzwrppwczvwdhh2rv72-oiio-1.3.12.drv' failed with exit code 1
cannot build derivation `/nix/store/jq1vmfmm3sbdi5ajcfjibj7y15js8fx0-blender-2.71.drv': 1 dependencies couldn't be built
error: build of `/nix/store/jq1vmfmm3sbdi5ajcfjibj7y15js8fx0-blender-2.71.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3628
