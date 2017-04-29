From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RStudio fails to build
Date: Sat, 29 Apr 2017 05:49:37 +0000
Message-ID: <25315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25315
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

RStudio fails to build even though it has built in the past successfully, which is odd because its build file hasn't changed in years.

### Steps to reproduce

Simply try building it and it bombs out.

`nix-env -f <nixpkgs-location> -iA rstudio` results in an error which looks like the following:
```
[ 32%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RErrorCategory.cpp.o
[ 33%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RExec.cpp.o
[ 33%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RFunctionHook.cpp.o
[ 33%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RJson.cpp.o
[ 34%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RJsonRpc.cpp.o
[ 34%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/ROptions.cpp.o
[ 34%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RRoutines.cpp.o
/tmp/nix-build-RStudio-0.98.110.drv-0/rstudio-0.98.110/src/cpp/r/RRoutines.cpp: In function 'void r::routines::registerAll()':
/tmp/nix-build-RStudio-0.98.110.drv-0/rstudio-0.98.110/src/cpp/r/RRoutines.cpp:49:21: error: 'struct R_CMethodDef' has no member named 'styles'
       nullMethodDef.styles = NULL;
                     ^
make[2]: *** [src/cpp/r/CMakeFiles/rstudio-r.dir/build.make:207: src/cpp/r/CMakeFiles/rstudio-r.dir/RRoutines.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:364: src/cpp/r/CMakeFiles/rstudio-r.dir/all] Error 2
make: *** [Makefile:150: all] Error 2
builder for ‘/nix/store/32azgxih4g3v6n0nhq454zfxk9xzzi1b-RStudio-0.98.110.drv’ failed with exit code 2
error: build of ‘/nix/store/32azgxih4g3v6n0nhq454zfxk9xzzi1b-RStudio-0.98.110.drv’ failed
```
## Technical details

* System: 17.09.git.f0fac3b (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09.git.7f3b857d0d"

Note that the last time this build worked for me was at commit f0fac3b578086066b47360de17618448d066b30e (which was around April 15th).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25315
