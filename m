From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake can not find OpenGL framework on Darwin
Date: Mon, 29 May 2017 00:42:09 +0000
Message-ID: <26197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26197
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a system without Command Line Tools or XCode and nix'es cmake can't find headers and tries to pick up system frameworks.

### Steps to reproduce

Try to build this:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "test";
  srcs = [
    (builtins.toFile "CMakeLists.txt" ''
      project(test)
      cmake_minimum_required(VERSION 2.8)
      find_package(OpenGL)
      message("ENV(CMAKE_INCLUDE_PATH): $ENV{CMAKE_INCLUDE_PATH}")
      message("ENV(CMAKE_PREFIX_PATH): $ENV{CMAKE_PREFIX_PATH}")
      message("OPENGL_LIBRARIES: ''${OPENGL_LIBRARIES}")
      message("OPENGL_INCLUDE_DIR: ''${OPENGL_INCLUDE_DIR}")
      message("OPENGL_gl_LIBRARY: ''${OPENGL_gl_LIBRARY}")
      message("OPENGL_glu_LIBRARY: ''${OPENGL_glu_LIBRARY}")
      message(FATAL_ERROR bail)
    '')
  ];
  unpackPhase = ''
    for file in $srcs; do
      ln -s $file $(stripHash "$file")
    done
  '';
  buildInputs = [ cmake darwin.apple_sdk.frameworks.OpenGL ];
}
```
On my system I get:
```
ENV(CMAKE_INCLUDE_PATH): /nix/store/8dxxh65v7smrmrsdlfaqc13lm91kz1js-libc++-4.0.0/include
ENV(CMAKE_PREFIX_PATH): /nix/store/z34mwwbwhj5r30wlfrf07ffp1p7c4dfq-cmake-3.7.2:/nix/store/czcjrrilxf52xkv6gmy4lz0mpzg50sb5-adv_cmds-osx-10.5.8-ps:/nix/store/x6m2lvccwmiwia5rz82nbknibq49pg48-apple-framework-OpenGL:/nix/store/dk1lssh8mql2wiack06c5f5kicd69wdx-CF-osx-10.9.5:/nix/store/8dxxh65v7smrmrsdlfaqc13lm91kz1js-libc++-4.0.0:/nix/store/ryxnhgxyvz4j4z6vmdrv20kj0kyi9gkh-clang-wrapper-4.0.0
OPENGL_LIBRARIES: /System/Library/Frameworks/OpenGL.framework
OPENGL_INCLUDE_DIR: OPENGL_INCLUDE_DIR-NOTFOUND
OPENGL_gl_LIBRARY: /System/Library/Frameworks/OpenGL.framework
OPENGL_glu_LIBRARY: /System/Library/Frameworks/OpenGL.framework
```
## Technical details

* System: Darwin
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre-git (d0f2361bc1ffdff631fc7ebb9c2ec1b08b135898)
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26197
