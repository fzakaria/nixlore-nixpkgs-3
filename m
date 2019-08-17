From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itk: 5.0.0 -> 5.0.1
Date: Sat, 17 Aug 2019 19:18:05 +0000
Message-ID: <66567.c522263621@nixpkgs.nixlore.dev>
In-Reply-To: <66567@nixpkgs.nixlore.dev>
References: <66567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66567#issuecomment-522263621
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on macos 10.13:
```
builder for '/nix/store/l9g39yk5rmqmpvwrp3pcc0342s8av45g-simpleitk-1.2.2.drv' failed with exit code 2; last 10 log lines:
  [ 97%] Swig source to generate TCL wrapping
  Scanning dependencies of target SimpleITKTclsh
  [ 97%] Building CXX object Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/SimpleITKTCL_wrap.cxx.o
  /tmp/nix-build-simpleitk-1.2.2.drv-0/source/build/Wrapping/Tcl/SimpleITKTCL_wrap.cxx:166:10: fatal error: 'tcl.h' file not found
  #include <tcl.h>
           ^~~~~~~
  1 error generated.
  make[2]: *** [Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/build.make:407: Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/SimpleITKTCL_wrap.cxx.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:2554: Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/all] Error 2
  make: *** [Makefile:152: all] Error 2
```
