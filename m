From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ATLAS build fail on darwin
Date: Tue, 03 Nov 2015 16:34:56 +0000
Message-ID: <10808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10808
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to build ATLAS on darwin since it is marked to review in the [broken darwin packages page](https://docs.google.com/spreadsheets/d/1t3YC5HqVN_aizZL_bD8vOzIC1bj3rMexU4pGFH03m7E/edit?pli=1#gid=0).
build all the dependencies takes about 6 hours and then fails with a `Segmentation fault`.

my system is OS X 10.9.5 on an Intel Core i5.

cc @jwiegley @pikajude @ttuegel 

```
/nix/store/y4cx4hiv40yc0xkz1as4lkbvk89k9ygg-gfortran-5.1.0/bin/gfortran -fomit-frame-pointer -mfpmath=sse -O2 -msse2 -fPIC -m64 -o xzuumtst zuumtst.o \
                   /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/lib/libtstatlas.a /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/lib/liblapack.a /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/lib/libcblas.a /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/lib/libf77blas.a \
                   /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/lib/libatlas.a -lm
/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin/ATLrun.sh /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin xzslvtst -n 167 -r 83 -O 2 c r \
                  >> /private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin/sanity.out
/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin/ATLrun.sh: line 4:  2363 Segmentation fault: 11  $atldir/$*
Makefile:9114: recipe for target 'zsanity_test' failed
make[3]: *** [zsanity_test] Error 139
make[3]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin'
Makefile:375: recipe for target 'sanity_test' failed
make[2]: *** [sanity_test] Error 2
make[2]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build/bin'
Make.top:27: recipe for target 'sanity_test' failed
make[1]: *** [sanity_test] Error 2
make[1]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-atlas-3.10.2-with-lapack.drv-0/ATLAS/build'
Makefile:577: recipe for target 'test' failed
make: *** [test] Error 2
builder for ‘/nix/store/9qzmkqil529v6d6aj6y1b2k3rar2wq2n-atlas-3.10.2-with-lapack.drv’ failed with exit code 2
error: build of ‘/nix/store/9qzmkqil529v6d6aj6y1b2k3rar2wq2n-atlas-3.10.2-with-lapack.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10808
