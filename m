From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 14 Jun 2021 13:30:06 +0000
Message-ID: <43795.c860686095@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-860686095
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to do the cross platform static dance and knee deep in I am stuck telling `qemu-aarch64-static` about the location of the dynamic linker (`ld-linux-aarch64.so.1`) for the generated binary:

```nix
# file minimal.nix, usage: nix-build --argstr system aarch64-linux minimal.nix -A hsStatic
# copy pasta from https://github.com/nh2/static-haskell-nix/issues/73#issue-549316223
# synthesize with
# https://github.com/nix-things-mobile/postgrest/blob/main/nix/static-haskell-package.nix
let
  compiler = "ghc884";

  nixpkgs = builtins.fetchTarball {
    url    = "https://github.com/nixos/nixpkgs/archive/8ed718c299934a929b8de238062c209ed9f8c994.tar.gz";
    sha256 = "0vkf308zib3x6k1h1r2mm5psck7ck96716cfdr21yrs41314qcbz";
  };

  static-haskell-nix = builtins.fetchTarball {
    url    = "https://github.com/nh2/static-haskell-nix/archive/749707fc90b781c3e653e67917a7d571fe82ae7b.tar.gz";

    sha256 = "155spda2lww378bhx68w6dxwqd5y6s9kin3qbgl2m23r3vmk3m3w";
  };

allOverlays =
    import nix/overlays;

overlays =
    [
      allOverlays.coreutils
      allOverlays.libuv
    ];

# Evaluated expression of the Nixpkgs repository.
  pkgs =
    import nixpkgs { inherit overlays; };

  patches =
    pkgs.callPackage nix/patches { };

  patchedNixpkgs =
    patches.applyPatches "patched-nixpkgs"
      nixpkgs
      [
        patches.nixpkgs-openssl-split-runtime-dependencies-of-static-builds
        #patches.nixpkgs-gdb-fix-libintl
      ];

  normalPkgs = import patchedNixpkgs {
    system = "aarch64-linux";

    config = { };

    inherit overlays;
  };

  # Each version of GHC needs a specific version of Cabal.
  defaultCabalPackageVersionComingWithGhc =
    {
      ghc884 = "Cabal_3_2_1_0";
    }."${compiler}";

  staticHaskell = import "${static-haskell-nix}/survey/default.nix" {
    inherit compiler normalPkgs defaultCabalPackageVersionComingWithGhc;
  };

lib =
    pkgs.haskell.lib;
in # staticHaskell.haskellPackages.hoogle
rec {

  # Static executable.
  hsStatic =
    lib.justStaticExecutables (lib.dontCheck (staticHaskell.haskellPackages.hledger));
}

```
```nix
# file nix/overlays/default.nix
{
  coreutils = import ./coreutils.nix;
  libuv = import ./libuv.nix;
}
```
```nix
# file nix/overlays/libuv.nix
self: super: {
  libuv = super.libuv.overrideAttrs (oldAttrs: {
    doCheck = false;
    doInstallCheck = false;
    checkTarget = false;
  });
}
```
```nix
# file nix/overlays/coreutils.nix
self: super: {
  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
    doCheck = false;
    doInstallCheck = false;
    checkTarget = false;
  });
}
```
```patch
# file nix/patches/nixpkgs-openssl-split-runtime-dependencies-of-static-builds.patch
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 2a586f9e9ef..20914b80a09 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -50,9 +50,22 @@ let
       substituteInPlace crypto/async/arch/async_posix.h \
         --replace '!defined(__ANDROID__) && !defined(__OpenBSD__)' \
                   '!defined(__ANDROID__) && !defined(__OpenBSD__) && 0'
+    '' + optionalString static
+    # On static builds, the ENGINESDIR will be empty, but its path will be
+    # compiled into the library. In order to minimize the runtime dependencies
+    # of packages that statically link openssl, we move it into the OPENSSLDIR,
+    # which will be separated into the 'etc' output.
+    ''
+      substituteInPlace Configurations/unix-Makefile.tmpl \
+        --replace 'ENGINESDIR=$(libdir)/engines-{- $sover_dirname -}' \
+                  'ENGINESDIR=$(OPENSSLDIR)/engines-{- $sover_dirname -}'
     '';
 
-    outputs = [ "bin" "dev" "out" "man" ] ++ optional withDocs "doc";
+    outputs =
+      [ "bin" "dev" "out" "man" ]
+      ++ optional withDocs "doc"
+      # Separate output for the runtime dependencies of the static build.
+      ++ optional static "etc";
     setOutputFlags = false;
     separateDebugInfo = !(stdenv.hostPlatform.useLLVM or false) && stdenv.cc.isGNU;
 
@@ -96,7 +109,17 @@ let
     configureFlags = [
       "shared" # "shared" builds both shared and static libraries
       "--libdir=lib"
-      "--openssldir=etc/ssl"
+      (if !static then
+         "--openssldir=etc/ssl"
+       else
+         # Separate the OPENSSLDIR into its own output, as its path will be
+         # compiled into 'libcrypto.a'. This makes it a runtime dependency of
+         # any package that statically links openssl, so we want to keep that
+         # output minimal. We need to prepend '/.' to the path in order to make
+         # it appear absolute before variable expansion, the 'prefix' would be
+         # prepended to it otherwise.
+         "--openssldir=/.$(etc)/etc/ssl"
+      )
     ] ++ lib.optionals withCryptodev [
       "-DHAVE_CRYPTODEV"
       "-DUSE_CRYPTODEV_DIGESTS"
@@ -126,6 +149,9 @@ let
       if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then
           rm "$out/lib/"*.a
       fi
+
+      # 'etc' is a separate output on static builds only.
+      etc=$out
     '' + lib.optionalString (!stdenv.hostPlatform.isWindows)
       # Fix bin/c_rehash's perl interpreter line
       #
@@ -147,14 +173,15 @@ let
       mv $out/include $dev/
 
       # remove dependency on Perl at runtime
-      rm -r $out/etc/ssl/misc
+      rm -r $etc/etc/ssl/misc
 
-      rmdir $out/etc/ssl/{certs,private}
+      rmdir $etc/etc/ssl/{certs,private}
     '';
 
     postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-      # Check to make sure the main output doesn't depend on perl
-      if grep -r '${buildPackages.perl}' $out; then
+      # Check to make sure the main output and the static runtime dependencies
+      # don't depend on perl
+      if grep -r '${buildPackages.perl}' $out $etc; then
         echo "Found an erroneous dependency on perl ^^^" >&2
         exit 1
       fi
```

[full log](https://paste.c-net.org/FlourishSherry)

> DESTDIR= \
prefix=/nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2 \
exec_prefix=/nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2 \
bindir=/nix/store/fzyasmc9pg3fd37di6k7p08xaa3nslrl-ncurses-6.2-dev/bin \
top_srcdir=.. \
srcdir=. \
datadir=/nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2/share \
ticdir=/nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2/share/terminfo \
source=terminfo.tmp \
cross_compiling=no \
/nix/store/ghlgamwp1v91y8jfkrlrkambf5p27qaw-bash-4.4-p23/bin/bash ./run_tic.sh
** Building terminfo database, please wait...
Running tic to install /nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2/share/terminfo ...
>
>	You may see messages regarding extended capabilities, e.g., AX.
	These are extended terminal capabilities which are compiled
	using
		tic -x
	If you have ncurses 4.2 applications, you should read the INSTALL
	document, and install the terminfo without the -x option.
>
>qemu-aarch64-static: Could not open '/lib/ld-linux-aarch64.so.1': No such file or directory
? tic could not build /nix/store/k6xp0rxpjlnlzgvjdxkh6y88myscrrb9-ncurses-6.2/share/terminfo
make[1]: *** [Makefile:93: install.data] Error 1
make[1]: Leaving directory '/build/ncurses-6.2/misc'
make: *** [Makefile:126: install] Error 2

What could possibly be done about this ?
