From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextpnr does not build on Darwin
Date: Sun, 01 Sep 2019 19:29:07 +0000
Message-ID: <67898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67898
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #67827 and ea34c61c0f1e8541de506ce627816c02c066a3f8 for details. The error is a trivially missing OpenGL dependency:

https://hydra.nixos.org/build/99106360

```
...
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - found
-- Found Threads: TRUE  
-- Boost version: 1.67.0
-- Found the following Boost libraries:
--   filesystem
--   thread
--   program_options
--   iostreams
--   system
--   chrono
--   date_time
--   atomic
--   regex
CMake Error at /nix/store/nlxwl472c6niki4an2mlga2xpv448g9r-cmake-3.14.5/share/cmake-3.14/Modules/FindPackageHandleStandardArgs.cmake:137 (message):
  Could NOT find OpenGL (missing: OPENGL_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/nlxwl472c6niki4an2mlga2xpv448g9r-cmake-3.14.5/share/cmake-3.14/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/nlxwl472c6niki4an2mlga2xpv448g9r-cmake-3.14.5/share/cmake-3.14/Modules/FindOpenGL.cmake:397 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:111 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-nextpnr-2019.08.21.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/zaja99pfw0bbbkxz8r4ljfca9b132f5i-nextpnr-2019.08.21.drv' failed with exit code 1
```

Trellis seems to work fine, as do other things, so fixing this should unblock FPGA-related projects on Darwin as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67898
