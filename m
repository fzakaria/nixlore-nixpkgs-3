From: "RCHG" <RCHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.RcppArmadillo seems to be broken
Date: Fri, 18 Oct 2019 11:03:27 +0000
Message-ID: <71331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71331
X-GitHub-Login: RCHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The installation of the derivation/package **rPackages.RcppArmadillo** in nixos 19.09 seems to be broken. 

**To Reproduce**
1. I had a working NixOS configuration.
2. I added several rPackages (about 10) everything went ok
3. When I added rPackages.RcppArmadillo it doesn't work.


**Expected behavior**
Smooth installation of the package


**Additional context**
Here is the relevant output I had after:

`> nixos-rebuild switch --upgrade --show-trace`

```
building '/nix/store/2z2v58822s24220rn30gqfl2j0x19i4q-r-RcppArmadillo-0.9.600.4.0.drv'...
unpacking sources
unpacking source archive /nix/store/ws0afs8b3x3yafy3jv6cxcyjrz0b5xzm-RcppArmadillo_0.9.600.4.0.tar.gz
source root is RcppArmadillo
setting SOURCE_DATE_EPOCH to timestamp 1563171749 of file RcppArmadillo/MD5
patching sources
patching script interpreter paths in configure
configure: interpreter directive changed from " /bin/sh" to "/nix/store/0qbl8rbx866x6985l0gj0fq33ssm5m4a-bash-4.4-p23/bin/sh"
configuring
building
running tests
installing
* installing *source* package 'RcppArmadillo' ...
file 'configure' has the wrong MD5 checksum
** using staged installation
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C++ compiler... yes
checking whether /nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 accepts -g... yes
checking how to run the C++ preprocessor... /nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 -E
checking whether we are using the GNU C++ compiler... (cached) yes
checking whether /nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 accepts -g... (cached) yes
checking whether g++ version is sufficient... yes, with OpenMP as version 8.3.0
checking for macOS... checking LAPACK_LIBS... system LAPACK found
checking for OpenMP... found and suitable
configure: creating ./config.status
config.status: creating inst/include/RcppArmadilloConfigGenerated.h
config.status: creating src/Makevars
** libs
/nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 -I"/nix/store/jx3cnb7x0h3bjr8j0383h6gr1352fk96-R-3.6.1/lib/R/include" -DNDEBUG  -I"/nix/store/g15w29yks8w12ms9knkj159b0p625rhj-r-Rcpp-1.0.2/library/Rcpp/include"  -I../inst/include -fopenmp -fpic  -g -O2  -c RcppArmadillo.cpp -o RcppArmadillo.o
/nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 -I"/nix/store/jx3cnb7x0h3bjr8j0383h6gr1352fk96-R-3.6.1/lib/R/include" -DNDEBUG  -I"/nix/store/g15w29yks8w12ms9knkj159b0p625rhj-r-Rcpp-1.0.2/library/Rcpp/include"  -I../inst/include -fopenmp -fpic  -g -O2  -c RcppExports.cpp -o RcppExports.o
/nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 -I"/nix/store/jx3cnb7x0h3bjr8j0383h6gr1352fk96-R-3.6.1/lib/R/include" -DNDEBUG  -I"/nix/store/g15w29yks8w12ms9knkj159b0p625rhj-r-Rcpp-1.0.2/library/Rcpp/include"  -I../inst/include -fopenmp -fpic  -g -O2  -c fastLm.cpp -o fastLm.o
/nix/store/c06rndzpgfscj0g7mb06h8y7sg3zvfym-gcc-wrapper-8.3.0/bin/c++ -std=gnu++11 -shared -L/nix/store/jx3cnb7x0h3bjr8j0383h6gr1352fk96-R-3.6.1/lib/R/lib -o RcppArmadillo.so RcppArmadillo.o RcppExports.o fastLm.o -fopenmp -L/nix/store/iviyazs24qzcgcjc5852v0drvggwckyk-openblas-0.3.7/lib -lopenblas -L/nix/store/iviyazs24qzcgcjc5852v0drvggwckyk-openblas-0.3.7/lib -lopenblas -L/nix/store/5a8rd920fr1hyjflr5iha8bg5bk38dzc-gfortran-7.4.0-lib/lib -L/nix/store/cxmhhdxinj755vx9lbbbvdzkgnq6qd26-gfortran-wrapper-7.4.0/bin -L/nix/store/b3izwh52chn50qy0i82dlhkdpz7n8b59-gfortran-7.4.0/lib/gcc/x86_64-unknown-linux-gnu/7.4.0 -L/nix/store/b3izwh52chn50qy0i82dlhkdpz7n8b59-gfortran-7.4.0/lib -lgfortran -lm -lquadmath -L/nix/store/jx3cnb7x0h3bjr8j0383h6gr1352fk96-R-3.6.1/lib/R/lib -lR
installing to /nix/store/07yia1nd2hv7jaajd7kkavmrfl1hy1cm-r-RcppArmadillo-0.9.600.4.0/library/00LOCK-RcppArmadillo/00new/RcppArmadillo/libs
** R
** inst
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
** building package indices
** installing vignettes
** testing if installed package can be loaded from temporary location
Error: package or namespace load failed for 'RcppArmadillo' in dyn.load(file, DLLpath = DLLpath, ...):
 unable to load shared object '/nix/store/07yia1nd2hv7jaajd7kkavmrfl1hy1cm-r-RcppArmadillo-0.9.600.4.0/library/00LOCK-RcppArmadillo/00new/RcppArmadillo/libs/RcppArmadillo.so':
  /nix/store/07yia1nd2hv7jaajd7kkavmrfl1hy1cm-r-RcppArmadillo-0.9.600.4.0/library/00LOCK-RcppArmadillo/00new/RcppArmadillo/libs/RcppArmadillo.so: undefined symbol: _ZNKSt13random_device13_M_getentropyEv
Error: loading failed
Execution halted
ERROR: loading failed
* removing '/nix/store/07yia1nd2hv7jaajd7kkavmrfl1hy1cm-r-RcppArmadillo-0.9.600.4.0/library/RcppArmadillo'
builder for '/nix/store/2z2v58822s24220rn30gqfl2j0x19i4q-r-RcppArmadillo-0.9.600.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/yyb7hcqada7kzy110dfw2vxi1y2wabn1-r-RcppArmadillo-0.9.600.4.0_fish-completions.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8nir7kav3yq8fxzwk4dfkhkkyc7g8x49-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1aw1cz1ys0csfxkz1vbgmsq8fb33f2gh-nixos-system-nixos-19.09.840.8bf142e001b.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1aw1cz1ys0csfxkz1vbgmsq8fb33f2gh-nixos-system-nixos-19.09.840.8bf142e001b.drv' failed
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71331
