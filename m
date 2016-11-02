From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Wed, 02 Nov 2016 07:25:22 +0000
Message-ID: <20062.c257791086@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-257791086
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same failure:

```
mv lispimag.mem interpreted.mem
./lisp.run -B . -N locale -E UTF-8 -Epathname 1:1 -Emisc 1:1 -norc -m 2MW -M interpreted.mem -q -c ../src/compiler.lisp -o ./
;; Compiling file /private/tmp/nix-build-clisp-2.49.drv-0/clisp-2.49/src/compiler.lisp ...
;; Wrote file /private/tmp/nix-build-clisp-2.49.drv-0/clisp-2.49/builddir/compiler.fas
0 errors, 0 warnings
*** - handle_fault error2 ! address = 0x10762aff8 not in [0x200000000,0x200292380) !
SIGSEGV cannot be cured. Fault address = 0x10762aff8.
GC count: 62
Space collected by GC: 154558888
Run time: 78 378664
Real time: 79 597395
GC time: 0 430694
Permanently allocated: 182360 bytes.
Currently in use: 12911216 bytes.
Free space: 155888 bytes.

*** - handle_fault error2 ! address = 0x105397f75 not in [0x200000000,0x200292380) !
SIGSEGV cannot be cured. Fault address = 0x105397f75.
GC count: 62
Space collected by GC: 154558888
Run time: 78 378729
Real time: 79 597461
GC time: 0 430694
Permanently allocated: 182360 bytes.
Currently in use: 12911216 bytes.
Free space: 155888 bytes.
make: *** [Makefile:1817: compiler.fas] Segmentation fault: 11 (core dumped)
make: *** Deleting file 'compiler.fas'
builder for ‘/nix/store/qshf5fqyb0wird2bc80m5nivj32277cx-clisp-2.49.drv’ failed with exit code 2
building path(s) ‘/nix/store/39lpwwcrmwwjhnf98aq1pibyhyaarfmg-clock-2016’
cannot build derivation ‘/nix/store/my981psq7c22djikz1s6rl52pqbg7vx0-texlive-xindy.bin-2016.drv’: 1 dependencies couldn't be built
killing process 95909
cannot build derivation ‘/nix/store/9mg8hacnshqqd0hpfpnygac0paflnagm-texlive-combined-full-2016.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6v4wkxv8i8q8ycxk0dgb00sqfq8hxr3b-all.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6v4wkxv8i8q8ycxk0dgb00sqfq8hxr3b-all.drv’ failed
```
