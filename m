From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Remove mathematica
Date: Mon, 07 Apr 2014 14:14:18 +0000
Message-ID: <2160.patch.6a284f13d908@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/6a284f13d908e55b57c48f768a7d81885a66ffc9
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 .../science/math/mathematica/default.nix      | 124 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 2 files changed, 126 deletions(-)
 delete mode 100644 pkgs/applications/science/math/mathematica/default.nix

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
deleted file mode 100644
index 997080ee303c..000000000000
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{ stdenv
-, coreutils
-, patchelf
-, requireFile
-, alsaLib
-, fontconfig
-, freetype
-, gcc
-, glib
-, libpng
-, ncurses
-, opencv
-, openssl
-, unixODBC
-, xlibs
-, zlib
-}:
-
-let
-  platform =
-    if stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux" then
-      "Linux"
-    else
-      throw "Mathematica requires i686-linux or x86_64 linux";
-in
-stdenv.mkDerivation rec {
-
-  name = "mathematica-9.0.0";
-
-  src = requireFile rec {
-    name = "Mathematica_9.0.0_LINUX.sh";
-    message = '' 
-      This nix expression requires that Mathematica_9.0.0_LINUX.sh is
-      already part of the store. Find the file on your Mathematica CD
-      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-    '';
-    sha256 = "106zfaplhwcfdl9rdgs25x83xra9zcny94gb22wncbfxvrsk3a4q";
-  };
-
-  buildInputs = [
-    coreutils
-    patchelf
-    alsaLib
-    coreutils
-    fontconfig
-    freetype
-    gcc.gcc
-    gcc.libc
-    glib
-    ncurses
-    opencv
-    openssl
-    unixODBC
-  ] ++ (with xlibs; [
-    libX11
-    libXext
-    libXtst
-    libXi
-    libXmu
-    libXrender
-    libxcb
-  ]);
-
-  ldpath = stdenv.lib.makeLibraryPath buildInputs
-    + stdenv.lib.optionalString (stdenv.system == "x86_64-linux")
-      (":" + stdenv.lib.makeSearchPath "lib64" buildInputs);
-
-  phases = "unpackPhase installPhase fixupPhase";
-
-  unpackPhase = ''
-    echo "=== Extracting makeself archive ==="
-    # find offset from file
-    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
-    dd if="$src" ibs=$offset skip=1 | tar -xf -
-    cd Unix
-  '';
-
-  installPhase = ''
-    cd Installer
-    # don't restrict PATH, that has already been done
-    sed -i -e 's/^PATH=/# PATH=/' MathInstaller
-
-    echo "=== Running MathInstaller ==="
-    ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -platforms=${platform} -silent
-  '';
-
-  preFixup = ''
-    echo "=== PatchElfing away ==="
-    find $out/libexec/Mathematica/SystemFiles -type f -perm +100 | while read f; do
-      type=$(readelf -h "$f" 2>/dev/null | grep 'Type:' | sed -e 's/ *Type: *\([A-Z]*\) (.*/\1/')
-      if [ -z "$type" ]; then
-        :
-      elif [ "$type" == "EXEC" ]; then
-        echo "patching $f executable <<"
-        patchelf \
-            --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" \
-            --set-rpath "${ldpath}" \
-            "$f"
-        patchelf --shrink-rpath "$f"
-      elif [ "$type" == "DYN" ]; then
-        echo "patching $f library <<"
-        patchelf \
-          --set-rpath "$(patchelf --print-rpath "$f"):${ldpath}" \
-          "$f" \
-          && patchelf --shrink-rpath "$f" \
-          || echo unable to patch ... ignoring 1>&2
-      else
-        echo "not patching $f <<: unknown elf type"
-      fi
-    done
-  '';
-
-  # all binaries are already stripped
-  dontStrip = true;
-
-  # we did this in prefixup already
-  dontPatchELF = true;
-
-  meta = {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = "unfree";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e07f237ca28..fff1e1ea86f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10146,8 +10146,6 @@ let
 
   openblas = callPackage ../development/libraries/science/math/openblas { };
 
-  mathematica = callPackage ../applications/science/math/mathematica { };
-
   ### SCIENCE/MOLECULAR-DYNAMICS
 
   gromacs = callPackage ../applications/science/molecular-dynamics/gromacs {
