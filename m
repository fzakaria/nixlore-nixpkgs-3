From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: langAda does not work with recent GCC versions
Date: Sun, 31 Dec 2017 21:00:40 +0000
Message-ID: <30500.c354623652@nixpkgs.nixlore.dev>
In-Reply-To: <30500@nixpkgs.nixlore.dev>
References: <30500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30500#issuecomment-354623652
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for posting this issue.  I'm also trying to get a more recent version of Ada running within Nix and wasn't sure whether this was a bug in Nix or just my particular setup.  I made a little progress in moving this forward, but still don't have a working solution.  Hopefully someone has suggestions on next steps, otherwise I'll keep noodling on this as time permits.

## Steps to reproduce
The simple one liner below was sufficient for me to recreate the issue:
```
nix-build -K -E 'with import <nixpkgs> {}; gcc7.cc.override { langCC=false; langAda=true; }'
```
## Output from build process:
```
[...]
applying patch /nix/store/iyxmj1i2bmbsmmim868kl28hsx4ibvsw-gnat-cflags.patch
patching file libada/Makefile.in
Hunk #1 FAILED at 55.
1 out of 1 hunk FAILED -- saving rejects to file libada/Makefile.in.rej
patching file gcc/ada/gcc-interface/Makefile.in
Hunk #1 FAILED at 105.
Hunk #2 FAILED at 193.
2 out of 2 hunks FAILED -- saving rejects to file gcc/ada/gcc-interface/Makefile.in.rej
note: keeping build directory ‘/tmp/nix-build-gcc-7.2.0.drv-0’
builder for ‘/nix/store/n3g3zpb3zzzylprg1lhgkiz18pwxhfr9-gcc-7.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/n3g3zpb3zzzylprg1lhgkiz18pwxhfr9-gcc-7.2.0.drv’ failed
```
## Partial solution
Since the existing patch seems to be the problem I worked on an update.  I cloned the whole nixpkgs repository per the instructions at https://github.com/NixOS/nixpkgs

I then updated the patch file at pkgs/development/compilers/gcc/gnat-cflags.patch to the following after examining the files from the above interrupted build in  /tmp/nix-build-gcc-7.2.0.drv-0
```diff
diff --git a/libada/Makefile.in b/libada/Makefile.in
index f5057a0..337e0c6 100644
--- a/libada/Makefile.in
+++ b/libada/Makefile.in
@@ -59,7 +59,7 @@
 CFLAGS=-g
 PICFLAG = @PICFLAG@
 GNATLIBFLAGS= -W -Wall -gnatpg -nostdinc
-GNATLIBCFLAGS= -g -O2
+GNATLIBCFLAGS= -g -O2 $(CFLAGS)
 GNATLIBCFLAGS_FOR_C = -W -Wall $(GNATLIBCFLAGS) $(CFLAGS_FOR_TARGET) \
        -fexceptions -DIN_RTS @have_getipinfo@

--- a/gcc/ada/gcc-interface/Makefile.in
+++ b/gcc/ada/gcc-interface/Makefile.in
@@ -110,7 +110,7 @@
 NO_SIBLING_ADAFLAGS = -fno-optimize-sibling-calls
 NO_REORDER_ADAFLAGS = -fno-toplevel-reorder
 GNATLIBFLAGS = -W -Wall -gnatpg -nostdinc
-GNATLIBCFLAGS = -g -O2
+GNATLIBCFLAGS = -g -O2 $(CFLAGS_FOR_TARGET)
 # Pretend that _Unwind_GetIPInfo is available for the target by default.  This
 # should be autodetected during the configuration of libada and passed down to
 # here, but we need something for --disable-libada and hope for the best.
@@ -194,7 +194,7 @@
 # Link flags used to build gnat tools.  By default we prefer to statically
 # link with libgcc to avoid a dependency on shared libgcc (which is tricky
 # to deal with as it may conflict with the libgcc provided by the system).
-GCC_LINK_FLAGS=-static-libstdc++ -static-libgcc
+GCC_LINK_FLAGS=-static-libstdc++ -static-libgcc $(CFLAGS_FOR_TARGET)

 # End of variables for you to override.

```
## Testing the build using the updated patch file
I used the same build command above but added the "-I" flag to use the customized git tree.  The "profiledCompiler = false; inherit (pkgs.gnatboot);" portion of the flags didn't seem to affect the success of the build process so I left those off.
```
nix-build -I nixpkgs=/<path>/<to>/<modified>/nixpkgs -K -E 'with import <nixpkgs> {}; gcc7.cc.override { langCC=false; langAda=true; }'
```
## Output from build using customized git tree
This proceeded much further in the build process, but still eventually failed.  The suspicious line below in the build output repeated many times but didn't seem to stop the build process:
``` 
[...]
/nix/store/zw02i6wm397cv1ghmkj8cyh8wcnp962p-gentoo-gnatboot-wrapper-4.1/nix-support/utils.sh: line 17: @extraPathTests@: command not found
[...]
```
Eventually the build stopped with the following output.  I'm not sure if the ranlib command stopped the build or if the warning for the "ar" command is part of the problem.
```config.status: executing depdir commands
mkdir -p -- .deps
g++ -std=gnu++98  -I../../../gcc-7.2.0/libcpp -I. -I../../../gcc-7.2.0/libcpp/../include -I../../../gcc-7.2.0/libcpp/include  -g -O2 -W -Wall -Wwrite-strings -Wmissing-format-attribute -pedan
g++ -std=gnu++98  -I../../../gcc-7.2.0/libcpp -I. -I../../../gcc-7.2.0/libcpp/../include -I../../../gcc-7.2.0/libcpp/include  -g -O2 -W -Wall -Wwrite-strings -Wmissing-format-attribute -pedan
rm -f libcpp.a
ar cru libcpp.a charset.o directives.o directives-only.o errors.o expr.o files.o identifiers.o init.o lex.o line-map.o macro.o mkdeps.o pch.o symtab.o traditional.o
ar: `u' modifier ignored since `D' is the default (see `U')
ranlib libcpp.a
make[3]: Leaving directory '/tmp/nix-build-gcc-7.2.0.drv-3/build/build-x86_64-unknown-linux-gnu/libcpp'
make[2]: Leaving directory '/tmp/nix-build-gcc-7.2.0.drv-3/build'
make[1]: *** [Makefile:22628: stage1-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcc-7.2.0.drv-3/build'
make: *** [Makefile:23402: profiledbootstrap] Error 2
note: keeping build directory ‘/tmp/nix-build-gcc-7.2.0.drv-3’
builder for ‘/nix/store/0kymjl4hv116af5w07f99y73ks4rqll9-gcc-7.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/0kymjl4hv116af5w07f99y73ks4rqll9-gcc-7.2.0.drv’ failed
```
