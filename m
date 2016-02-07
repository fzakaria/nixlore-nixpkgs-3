From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: glfw3 fails to build
Date: Sun, 07 Feb 2016 02:35:30 +0000
Message-ID: <12857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12857
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: fresh `closure-size`.

```
these derivations will be built:
  /nix/store/yp8cx7js23dhgxpmpij95ll9ah7fh080-glfw-3.1.2.drv
building path(s) ‘/nix/store/hvy8w43602hisryrnicwcsv3wsrjia3k-glfw-3.1.2’
unpacking sources
unpacking source archive /nix/store/a747mian6r3k97f234h8416drz7g8qf5-GLFW-3.1.2-src
source root is GLFW-3.1.2-src
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_NAME_DIR=/nix/store/hvy8w43602hisryrnicwcsv3wsrjia3k-glfw-3.1.2/lib -DCMAKE_INSTALL_PREFIX=/nix/store/hvy8w43602hisryrnicwcsv3wsrjia3k-glfw-3.1.2 -DBUILD_SHARED_LIBS=ON 
-- The C compiler identification is GNU 4.9.3
-- Check for working C compiler: /nix/store/sihykq4gh9g13ky34yx6ffdfmlw8j8pn-gcc-wrapper-4.9.3/bin/gcc
-- Check for working C compiler: /nix/store/sihykq4gh9g13ky34yx6ffdfmlw8j8pn-gcc-wrapper-4.9.3/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Found OpenGL: /nix/store/xv82xjjs8aqfqr40kh93gyhhjbwzmiid-mesa-11.1.1/lib/libGL.so  
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE  
-- Could NOT find Doxygen (missing:  DOXYGEN_EXECUTABLE) 
-- Using X11 for window creation
-- Using GLX for context creation
-- Looking for XOpenDisplay in /nix/store/mwbpv2zcdnq9zqvs3sx570axwjsz0w58-libX11-1.6.3/lib/libX11.so;/nix/store/c19nnxy69j2yylm90l0l08c0aqckq3cl-libXext-1.3.3/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/mwbpv2zcdnq9zqvs3sx570axwjsz0w58-libX11-1.6.3/lib/libX11.so;/nix/store/c19nnxy69j2yylm90l0l08c0aqckq3cl-libXext-1.3.3/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Found X11: /nix/store/mwbpv2zcdnq9zqvs3sx570axwjsz0w58-libX11-1.6.3/lib/libX11.so
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
MATH_LIBRARY (ADVANCED)
    linked by target "boing" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "gears" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "heightmap" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "particles" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "wave" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "simple" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "splitview" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "windows" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "sharing" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "tearing" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "events" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "gamma" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "title" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "threads" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "empty" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "msaa" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "glfwinfo" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "iconify" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "monitors" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "cursor" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "joysticks" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "clipboard" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "reopen" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
RT_LIBRARY (ADVANCED)
    linked by target "particles" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/examples
    linked by target "threads" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests
    linked by target "empty" in directory /tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/tests

-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-glfw-3.1.2.drv-0/GLFW-3.1.2-src/build/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/yp8cx7js23dhgxpmpij95ll9ah7fh080-glfw-3.1.2.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12857
