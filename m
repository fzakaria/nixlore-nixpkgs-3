From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: Fortran compiler version does not match gcc version
Date: Tue, 20 Jun 2017 10:54:20 +0000
Message-ID: <26723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26723
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install `pkgs.sage`:

~~~~
building path(s) ‘/nix/store/namv08xsigxalaa1q3lmnjhjrvh38rhv-sage-6.8’
unpacking sources
unpacking source archive /nix/store/gn9hdymc4myhnb0spc8nhmmn3cbrgdp5-sage-6.8.tar.gz
source root is sage-6.8
setting SOURCE_DATE_EPOCH to timestamp 1437917754 of file sage-6.8/configure
patching sources
applying patch /nix/store/s3g9sif9qkhlja7f8w4pz8my90mjvn5x-spkg-singular.patch
patching file build/pkgs/singular/spkg-install
applying patch /nix/store/n0i0kvz9wj5x867k8jjgbgyp2rrijxy3-spkg-python.patch
patching file build/pkgs/python2/spkg-install
applying patch /nix/store/fhssbihyqrszfh9baxznxrq0c8f589cw-spkg-git.patch
patching file build/pkgs/git/spkg-install
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/namv08xsigxalaa1q3lmnjhjrvh38rhv-sage-6.8
checking for a BSD-compatible install... /nix/store/xrayq759aa0py4s5qa52068vf2qdc1af-coreutils-8.27/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/xrayq759aa0py4s5qa52068vf2qdc1af-coreutils-8.27/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking for root user... no
checking build system type... x86_64-apple-darwin16.7.0
checking host system type... x86_64-apple-darwin16.7.0
find: '/private/var/folders/sd/00sk0kcj1vqcxg1ygth7vl6h0000gn/T/nix-build-sage-6.8.drv-0/sage-6.8/local/var/lib/sage/installed': No such file or directory
checking for ar... yes
checking for m4... yes
checking for ranlib... yes
checking for strip... yes
checking for GNU or BSD tar... /nix/store/dpw1fyy35ljxxwcjb8fbdh9yhyxskf4n-gnutar-1.29/bin/tar
checking for latex... yes
checking for perl... /nix/store/3hhkp5ynxdrgr27ci9pfb4lvw648z7qz-perl-5.24.1/bin/perl
checking for Perl version 5.8.0 or later... yes
checking for dpkg... no
checking for dpkg-architecture... no
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of clang... none
checking how to run the C preprocessor... clang -E
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... none
checking whether we are using the GNU Fortran compiler... yes
checking whether gfortran accepts -g... yes
checking how to run the C++ preprocessor... clang++ -E
checking for grep that handles long lines and -e... /nix/store/lw7rcnr2zgjwqw2dz8zf771vjvyj9yq6-gnugrep-3.0/bin/grep
checking for egrep... /nix/store/lw7rcnr2zgjwqw2dz8zf771vjvyj9yq6-gnugrep-3.0/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking complex.h usability... yes
checking complex.h presence... yes
checking for complex.h... yes
checking for clang option to accept ISO C99... none needed
checking for Fortran flag needed to accept free-form source... -ffree-form
checking if gcc accepts -dumpversion option... yes
checking gcc version... 4.2.1
checking if g++ accepts -dumpversion option... yes
checking g++ version... 4.2.1
configure: Although gcc and g++ are both version 4.2.1
configure: the Fortran compiler gfortran is some other version.
configure: The output from gfortran --version is below.

GNU Fortran (GCC) 5.4.0
Copyright (C) 2015 Free Software Foundation, Inc.

GNU Fortran comes with NO WARRANTY, to the extent permitted by law.
You may redistribute copies of GNU Fortran
under the terms of the GNU General Public License.
For more information about these matters, see the file named COPYING


configure: error: Exiting, since the Fortran compiler is not the same version as the C and C++ compilers
builder for ‘/nix/store/cmnbvw4l52rkg5299k3mni905f84h8h5-sage-6.8.drv’ failed with exit code 1
error: build of ‘/nix/store/cmnbvw4l52rkg5299k3mni905f84h8h5-sage-6.8.drv’ failed
~~~~

Probably, some macOS specific trouble, have not investigated yet.
Sage is already marked is broken, but, probably, for a different reason.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26723
