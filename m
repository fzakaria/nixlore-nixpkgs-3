From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdb-multitarget seemingly isn't
Date: Fri, 23 Dec 2016 12:33:33 +0000
Message-ID: <21374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21374
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -multitarget version of gdb doesn't _appear_ to be very multi-target:
```
deepfire@andromedae:~$ nix-shell --pure --packages gdb-multitarget --command 'gdb --configuration'
This GDB was configured as follows:
   configure --host=x86_64-pc-linux-gnu --target=x86_64-pc-linux-gnu
             --with-auto-load-dir=$debugdir:$datadir/auto-load
             --with-auto-load-safe-path=$debugdir:$datadir/auto-load
             --with-expat
             --with-gdb-datadir=/nix/store/8c18rx0v08vzki1mny3014gm2bc0365v-gdb-7.12/share/gdb (relocatable)
             --with-jit-reader-dir=/nix/store/8c18rx0v08vzki1mny3014gm2bc0365v-gdb-7.12/lib/gdb (relocatable)
             --without-libunwind-ia64
             --without-lzma
             --with-python=/nix/store/l3jcnyai15il7g6m6wxpvcmnw8ax1p2z-python-2.7.12
             --without-guile
             --with-separate-debug-dir=/run/current-system/sw/lib/debug
             --without-babeltrace

("Relocatable" means the directory can be moved with the GDB installation
tree, and GDB will still find it.)
```

* System: 17.03.git.b95daa4 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03.git.b95daa4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21374
