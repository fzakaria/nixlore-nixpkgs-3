From: "nycnewman" <nycnewman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clisp doesn't build on Darwin
Date: Tue, 01 Nov 2016 18:47:55 +0000
Message-ID: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062
X-GitHub-Login: nycnewman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempting to install texlive.combined.scheme-full on macOS Sierra fails during clisp compilation step with following message:

Welcome to GNU CLISP 2.49 (2010-07-07) <http://clisp.cons.org/>

.... lots of messages about loading file xxx.lisp

;; Loading file /private/var/folders/t7/p76q77kx7m55wtpsswwmb8sw0000gn/T/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/config.lisp ...
;; Loaded file /private/var/folders/t7/p76q77kx7m55wtpsswwmb8sw0000gn/T/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/config.lisp
Bytes permanently allocated:            182,360
Bytes currently in use:              10,030,400
Bytes available until next GC:        2,507,600
Bye.
mv lispimag.mem interpreted.mem
./lisp.run -B . -N locale -E UTF-8 -Epathname 1:1 -Emisc 1:1 -norc -m 2MW -M interpreted.mem -q -c ../src/compiler.lisp -o ./
;; Compiling file /private/var/folders/t7/p76q77kx7m55wtpsswwmb8sw0000gn/T/nix-build-clisp-2.49.drv-0/clisp-2.49/src/compiler.lisp ...
;; Wrote file /private/var/folders/t7/p76q77kx7m55wtpsswwmb8sw0000gn/T/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/compiler.fas
0 errors, 0 warnings
*** - handle_fault error2 ! address = 0x106c25ff8 not in [0x200000000,0x200296800) !
SIGSEGV cannot be cured. Fault address = 0x106c25ff8.
GC count: 62
Space collected by GC: 154829416
Run time: 84 163342
Real time: 85 271810
GC time: 0 396006
Permanently allocated: 182360 bytes.
Currently in use: 12672456 bytes.
Free space: 504432 bytes.

*** - handle_fault error2 ! address = 0x10499bf75 not in [0x200000000,0x200296800) !
SIGSEGV cannot be cured. Fault address = 0x10499bf75.
GC count: 62
Space collected by GC: 154829416
Run time: 84 163422
Real time: 85 271892
GC time: 0 396006
Permanently allocated: 182360 bytes.
Currently in use: 12672456 bytes.
Free space: 504432 bytes.
make: *** [Makefile:1817: compiler.fas] Segmentation fault: 11
make: *** Deleting file 'compiler.fas'
builder for ‘/nix/store/qshf5fqyb0wird2bc80m5nivj32277cx-clisp-2.49.drv’ failed with exit code 2
building path(s) ‘/nix/store/kkq647kjq0j4212ayrdglz442ivbv2q0-clrscode-1.7’
cannot build derivation ‘/nix/store/my981psq7c22djikz1s6rl52pqbg7vx0-texlive-xindy.bin-2016.drv’: 1 dependencies couldn't be built
killing process 90918
cannot build derivation ‘/nix/store/9mg8hacnshqqd0hpfpnygac0paflnagm-texlive-combined-full-2016.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9mg8hacnshqqd0hpfpnygac0paflnagm-texlive-combined-full-2016.drv’ failed
### Steps to reproduce

Try to install texlive full package on macOS Sierra, i.e.

nix-env -f '<nixpkgs>' -iA texlive.combined.scheme-full

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS Sierra 10.12.1 on macBook Pro 16Gb

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03pre94812.3c6e0f1"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20062
