From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Wed, 05 Apr 2017 01:21:54 +0000
Message-ID: <24637.c291700629@nixpkgs.nixlore.dev>
In-Reply-To: <24637@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#issuecomment-291700629
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 adding this to `csdp` made it work:

```patch
diff --git a/pkgs/applications/science/math/csdp/default.nix b/pkgs/applications/science/math/csdp/default.nix
index 7aafe9da41..353607a0fc 100644
--- a/pkgs/applications/science/math/csdp/default.nix
+++ b/pkgs/applications/science/math/csdp/default.nix
@@ -14,6 +14,15 @@ stdenv.mkDerivation {
     substituteInPlace Makefile --replace /usr/local/bin $out/bin
   '';
 
+  # If we don't set this here (just setting it as a derivation variable gets overridden by something)
+  # something earlier in the build sets CC=clang (on Darwin) which skips the cc provided by the
+  # gfortran wrapper, which then doesn't include sensible library search paths. This should be done
+  # more cleanly, by making the fortran wrapper propagate the underlying libraries more cleanly, but
+  # I'm scared of changing the wrapper right now so for now this should work.
+  preBuild = ''
+    export CC=cc
+  '';
+
   preInstall = ''
     rm -f INSTALL
     mkdir -p $out/bin
```

So basically, it works on Linux because they look for `gcc` by default, and adding `gfortran` to `buildInputs` puts `gfortran/bin/gcc` sooner in the `$PATH`, which then means that you use the `gfortran` wrapper's `gcc` which adds the proper library search paths.

So in essence, it sort of feels like it works by accident on Linux. The proper behavior IMO is to use the `stdenv` C compiler properly, and `gfortran`'s wrapper should provide some `lib` directory forwarding. Otherwise my patch above will force us to build `csdp` with `gcc` (instead of `clang`), but I don't think it makes sense to have to switch compiler just to get some fortran libraries.

Another simple fix would be to use `gfortran.cc` in the `buildInputs`, but then that barfs up a bunch of symbol errors when building with `clang`:

```
...
clang -O3 -ansi -Wall -DNOSHORTS -DUSEGETTIME -I../include   -c -o sortentries.o sortentries.c
ar cr libsdp.a  readprob.o sdp.o op_o.o psd_feas.o op_a.o op_at.o  Fnorm.o calc_pobj.o calc_dobj.o trace_prod.o zero_mat.o mat_mult.o sym_mat.o copy_mat.o addscaledmat.o  user_exit.o make_i.o allocmat.o initsoln.o initparams.o add_mat.o writesol.o readsol.o easysdp.o writeprob.o solvesys.o makefill.o mat_multsp.o norms.o linesearch.o matvec.o chol.o qreig.o tweakgap.o freeprob.o packed.o sortentries.o
make[1]: Leaving directory '/private/var/folders/vv/17b_hycx691699h20v458fnh0000gn/T/nix-build-csdp-6.1.1.drv-0/Csdp-6.1.1/lib'
cd solver; make csdp
make[1]: Entering directory '/private/var/folders/vv/17b_hycx691699h20v458fnh0000gn/T/nix-build-csdp-6.1.1.drv-0/Csdp-6.1.1/solver'
clang -O3 -ansi -Wall -DNOSHORTS -DUSEGETTIME -I../include    -c -o csdp.o csdp.c
clang -O3 -ansi -Wall -DNOSHORTS -DUSEGETTIME -I../include  csdp.o -L../lib -lsdp -llapack -lblas -lgfortran -lm -o csdp
clang-3.7: warning: argument unused during compilation: '-ansi'
Undefined symbols for architecture x86_64:
  "___addtf3", referenced from:
      __gfortran_random_r16 in libgfortran.a(random.o)
      __gfortran_arandom_r16 in libgfortran.a(random.o)
  "___divtf3", referenced from:
      _write_float in libgfortran.a(write.o)
  "___eqtf2", referenced from:
      _write_float in libgfortran.a(write.o)
  "___floatunditf", referenced from:
      __gfortran_random_r16 in libgfortran.a(random.o)
      __gfortran_arandom_r16 in libgfortran.a(random.o)
  "___getf2", referenced from:
      _write_float in libgfortran.a(write.o)
  "___gttf2", referenced from:
      _write_float in libgfortran.a(write.o)
  "___lttf2", referenced from:
      _write_float in libgfortran.a(write.o)
  "___multf3", referenced from:
      _write_float in libgfortran.a(write.o)
      __gfortran_random_r16 in libgfortran.a(random.o)
      __gfortran_arandom_r16 in libgfortran.a(random.o)
  "___subtf3", referenced from:
      _write_float in libgfortran.a(write.o)
  "_finiteq", referenced from:
      _write_float in libgfortran.a(write.o)
  "_isnanq", referenced from:
      _write_float in libgfortran.a(write.o)
  "_quadmath_snprintf", referenced from:
      _write_float in libgfortran.a(write.o)
  "_signbitq", referenced from:
      _write_float in libgfortran.a(write.o)
  "_strtoflt128", referenced from:
      __gfortrani_convert_real in libgfortran.a(read.o)
      __gfortrani_convert_infnan in libgfortran.a(read.o)
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:126: csdp] Error 1
make[1]: Leaving directory '/private/var/folders/vv/17b_hycx691699h20v458fnh0000gn/T/nix-build-csdp-6.1.1.drv-0/Csdp-6.1.1/solver'
make: *** [Makefile:12: all] Error 2
builder for ‘/nix/store/qw868zzbhczwdnaqx29nznpp5mab9i4b-csdp-6.1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/qw868zzbhczwdnaqx29nznpp5mab9i4b-csdp-6.1.1.drv’ failed
```

I assume those missing symbols get magically passed in by `gcc` somehow. If I manually go add a couple more things, it works, but I'm not sure what the right way to do it is:

```patch
diff --git a/pkgs/applications/science/math/csdp/default.nix b/pkgs/applications/science/math/csdp/default.nix
index 7aafe9da41..9205f3e5d3 100644
--- a/pkgs/applications/science/math/csdp/default.nix
+++ b/pkgs/applications/science/math/csdp/default.nix
@@ -8,12 +8,14 @@ stdenv.mkDerivation {
     sha256 = "1f9ql6cjy2gwiyc51ylfan24v1ca9sjajxkbhszlds1lqmma8n05";
   };
 
-  buildInputs = [ blas gfortran liblapack ];
+  buildInputs = [ blas gfortran.cc liblapack ];
 
   postPatch = ''
     substituteInPlace Makefile --replace /usr/local/bin $out/bin
   '';
 
+  NIX_LDFLAGS = "-lgcc_ext.10.5 -lquadmath";
+
   preInstall = ''
     rm -f INSTALL
     mkdir -p $out/bin
```

Perhaps when building `libgfortran.dylib` on darwin, we manually add library dependencies on those two, so downstream dependencies don't need to care?

@vcunat @LnL7 thoughts welcome!
