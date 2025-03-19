From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Wed, 19 Mar 2025 19:17:43 +0000
Message-ID: <67576.c2737766941@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2737766941
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GIMP 3.0 does not build on aarch64-darwin.

I can get it to build with the following attributes:
```nix
    gimp.overrideAttrs (final: prev: {
      mesonFlags = prev.mesonFlags ++ [
        "-Dlinux-input=disabled"
        "-Dheadless-tests=disabled"
        "-Dopenmp=disabled"
      ];
      doCheck = false;

      preBuild = ''
        # Our gobject-introspection patches make the shared library paths absolute
        # in the GIR files. When running GIMP in build or check phase, it will try
        # to use plug-ins, which import GIMP introspection files which will try
        # to load the GIMP libraries which will not be installed yet.
        # So we need to replace the absolute path with a local one.
        # We are using a symlink that will be overridden during installation.
        set -x
        mkdir -p "$out/lib"
        ln -s "$PWD/libgimp/libgimp-3.0.0.dylib" "$out/lib/libgimp-3.0.0.dylib"
        ln -s "$PWD/libgimpbase/libgimpbase-3.0.0.dylib" "$out/lib/libgimpbase-3.0.0.dylib"
        ln -s "$PWD/libgimpcolor/libgimpcolor-3.0.0.dylib" "$out/lib/libgimpcolor-3.0.0.dylib"
        ln -s "$PWD/libgimpconfig/libgimpconfig-3.0.0.dylib" "$out/lib/libgimpconfig-3.0.0.dylib"
        ln -s "$PWD/libgimpmath/libgimpmath-3.0.0.dylib" "$out/lib/libgimpmath-3.0.0.dylib"
        ln -s "$PWD/libgimpmodule/libgimpmodule-3.0.0.dylib" "$out/lib/libgimpmodule-3.0.0.dylib"
      '';
    })
```
(not sure if the `doCheck = false` is required or not)

However, it then does not launch (doesn't matter if it's started from $out or as an app bundle)
```
$ /nix/store/8sj347wsldghcdjvzf6afvm5njpkpwyp-gimp-3.0.0/bin/gimp
GIMP is started in the build directory
../babl/babl-internal.h:210 void babl_log(const char *, ...)()
        WARNING: the babl installation seems broken, no extensions found in queried
BABL_PATH (/nix/store/8sj347wsldghcdjvzf6afvm5njpkpwyp-gimp-3.0.0/lib/babl-0.1) this means no SIMD/instructions/special case fast paths and
only slow reference conversions are available, applications might still
run but software relying on babl for conversions will be slow

../babl/babl-internal.h:218 void babl_fatal(const char *, ...)()
        const Babl *babl_format(const char *)("CIE Lab float"): not found
sh: gdb: command not found
```
