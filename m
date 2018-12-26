From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mprime build failure on macos 10.14.1
Date: Wed, 26 Dec 2018 19:40:44 +0000
Message-ID: <52933.c450014926@nixpkgs.nixlore.dev>
In-Reply-To: <52933@nixpkgs.nixlore.dev>
References: <52933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52933#issuecomment-450014926
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I did try to fix it
```diff
diff --git i/pkgs/tools/misc/mprime/default.nix w/pkgs/tools/misc/mprime/default.nix
index e18e9020e1d..66c216b552e 100644
--- i/pkgs/tools/misc/mprime/default.nix
+++ w/pkgs/tools/misc/mprime/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, unzip, curl, hwloc, gmp }:
+{ stdenv, lib, fetchurl, unzip, curl, hwloc, gmp, CoreFoundation, IOKit, libcxx }:
 
 let
   srcDir =
@@ -26,13 +26,21 @@ stdenv.mkDerivation rec {
   unpackCmd = "unzip -d src -q $curSrc || true";
 
   nativeBuildInputs = [ unzip ];
-  buildInputs = [ curl hwloc gmp ];
+  buildInputs = [ curl hwloc gmp ] ++ lib.optionals stdenv.isDarwin [ CoreFoundation IOKit ];
+
+  makeFlags = [ "CC=cc" "CPP=cpp" ] ++ lib.optionals stdenv.isDarwin [ "ENVP=MACOSX_DEPLOYMENT_TARGET=10.10" ];
+
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace macosx64/makefile --replace "-lstdc++" "-lc++"
+  '';
 
   patches = [ ./makefile.patch ];
 
   buildPhase = ''
-    make -C gwnum -f ${gwnum}
-    make -C ${srcDir}
+    make $makeFlags -C gwnum -f ${gwnum}
+    make $makeFlags -C ${srcDir}
   '';
 
   installPhase = ''
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index dbf1c2e4e39..6c51594e0fc 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -4279,7 +4279,9 @@ in
 
   mpage = callPackage ../tools/text/mpage { };
 
-  mprime = callPackage ../tools/misc/mprime { };
+  mprime = callPackage ../tools/misc/mprime {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
+  };
 
   mpw = callPackage ../tools/security/mpw { };
```
but I got stuck with the following error
```
...
MACOSX_DEPLOYMENT_TARGET=10.10 cc -I.. -I../gwnum -I../linux -O2 -DX86_64 -DCOMMAND_LINE_MPRIME -m64 -c menu.c
MACOSX_DEPLOYMENT_TARGET=10.10 cc -m64 -Wl,-no_pie -o mprime prime.o menu.o ../prime95/macosx64/factor64.o ../gwnum/amd64/release/gwnum.a -lm -lpthread -lhwloc -lcurl -framework IOKit -framework CoreFoundation -lc++ -lgmp
Undefined symbols for architecture x86_64:
  "_gwasm_constants", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwdbldbl_data_alloc", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwfft_base", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
      _gianttogw in gwnum.a(gwnum.o)
      _is_big_word in gwnum.a(gwnum.o)
      _bitaddr in gwnum.a(gwnum.o)
      _gwsetaddinatpowerofb in gwnum.a(gwnum.o)
      _gwsetaddin in gwnum.a(gwnum.o)
      _nonbase2_gianttogw in gwnum.a(gwnum.o)
      ...
  "_gwfft_partial_weight", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwfft_partial_weight_inverse_sloppy", referenced from:
      _get_fft_value in gwnum.a(gwnum.o)
  "_gwfft_partial_weight_sloppy", referenced from:
      _raw_gwsetaddin in gwnum.a(gwnum.o)
      _set_fft_value in gwnum.a(gwnum.o)
  "_gwfft_weight", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwfft_weight_exponent", referenced from:
      _yr4dwpn_build_norm_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_biglit_table in gwnum.a(gwtables.o)
      _r4dwpn_build_norm_table in gwnum.a(gwtables.o)
      _r4_build_biglit_table in gwnum.a(gwtables.o)
      _r4dwpn_build_biglit_table in gwnum.a(gwtables.o)
      _hg_build_biglit_table in gwnum.a(gwtables.o)
  "_gwfft_weight_inverse", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwfft_weight_inverse_sloppy", referenced from:
      _get_fft_value in gwnum.a(gwnum.o)
  "_gwfft_weight_setup", referenced from:
      _internal_gwsetup in gwnum.a(gwnum.o)
  "_gwfft_weight_sloppy", referenced from:
      _raw_gwsetaddin in gwnum.a(gwnum.o)
      _set_fft_value in gwnum.a(gwnum.o)
  "_gwfft_weights3", referenced from:
      _yr4_build_onepass_norm_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      _r4_build_norm_table in gwnum.a(gwtables.o)
      _hg_build_norm_table in gwnum.a(gwtables.o)
  "_gwfft_weights_fudged", referenced from:
      _yr4dwpn_build_norm_table in gwnum.a(gwtables.o)
      _r4dwpn_build_norm_table in gwnum.a(gwtables.o)
  "_gwsincos", referenced from:
      _r4_build_pass2_real_table in gwnum.a(gwtables.o)
      _hg_build_premult_table in gwnum.a(gwtables.o)
      _hg_build_plus1_table in gwnum.a(gwtables.o)
  "_gwsincos012by_weighted", referenced from:
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos1234by_raw", referenced from:
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos125by", referenced from:
      _yr4_build_onepass_sincos_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_real_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_fixed_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos12by", referenced from:
      _yr4_build_onepass_sincos_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_complex_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_real_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4_build_pass2_complex_table in gwnum.a(gwtables.o)
      ...
  "_gwsincos12by_raw", referenced from:
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos13by", referenced from:
      _yr4_build_onepass_sincos_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_real_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_pass1_table in gwnum.a(gwtables.o)
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos15913by", referenced from:
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos15by", referenced from:
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_real_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      ...
  "_gwsincos15by_weighted", referenced from:
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos1by", referenced from:
      _yr4_build_onepass_sincos_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_complex_table in gwnum.a(gwtables.o)
      _yr4_build_pass2_real_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4_build_pass2_complex_table in gwnum.a(gwtables.o)
      ...
  "_gwsincos1by_raw", referenced from:
      _yr4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos1plus01234567by", referenced from:
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_pass1_table in gwnum.a(gwtables.o)
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos1plus0123by", referenced from:
      _yr4_build_onepass_sincos_table in gwnum.a(gwtables.o)
      _yr4dwpn_build_fixed_pass1_table in gwnum.a(gwtables.o)
      _r4_build_pass1_table in gwnum.a(gwtables.o)
      _r4delay_build_fixed_premult_table in gwnum.a(gwtables.o)
      _r4delay_build_pass1_table in gwnum.a(gwtables.o)
      _r4dwpn_build_pass1_table in gwnum.a(gwtables.o)
  "_gwsincos3", referenced from:
      _r4_build_pass2_real_table in gwnum.a(gwtables.o)
      _hg_build_sin_cos_table in gwnum.a(gwtables.o)
  "_gwsincos5", referenced from:
      _r4_build_pass2_real_table in gwnum.a(gwtables.o)
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:25: mprime] Error 1
make: Leaving directory '/private/tmp/nix-build-mprime-29.4b7.drv-0/src/macosx64'
builder for '/nix/store/2qi6d96wv5g7y5kz0q4l5vzywvkhr2xj-mprime-29.4b7.drv' failed with exit code 2
error: build of '/nix/store/2qi6d96wv5g7y5kz0q4l5vzywvkhr2xj-mprime-29.4b7.drv' failed
```
