From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add new package for Gerbil
Date: Sat, 03 Jun 2017 00:30:46 +0000
Message-ID: <26338.patch.2bc32d941e4a@nixpkgs.nixlore.dev>
In-Reply-To: <26338@nixpkgs.nixlore.dev>
References: <26338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26338/commits/2bc32d941e4a8accff05d3d24ee9f2df162a7cf8
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/default.nix | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/compilers/gerbil/default.nix

diff --git a/pkgs/development/compilers/gerbil/default.nix b/pkgs/development/compilers/gerbil/default.nix
new file mode 100644
index 000000000000..1bad0a86071e
--- /dev/null
+++ b/pkgs/development/compilers/gerbil/default.nix
@@ -0,0 +1,74 @@
+{ stdenv, fetchurl, fetchgit, gambit, openssl, zlib, coreutils, rsync, bash }:
+
+stdenv.mkDerivation rec {
+  name    = "gerbil-${version}";
+
+  version = "0.10";
+  src = fetchurl {
+    url    = "https://github.com/vyzo/gerbil/archive/v${version}.tar.gz";
+    sha256 = "14wzdnifr99g1mvm2xwks97nhaq62hfx43pxcw9gs647i7cymbly";
+  };
+
+  #version = "v0.7-49-g767926d";
+  #src = fetchgit {
+  #  url = "https://github.com/vyzo/gerbil.git";
+  #  rev = "767926d7d6dde7e717cc51307f07e21859c79989";
+  #  sha256 = "089lzsjmb43nns70pvn3kqg1gx6alsarbphvmh2a6qimnscdgv5z";
+  #};
+  # src = /home/fare/src/scheme/gerbil ;
+
+  buildInputs = [ gambit openssl zlib coreutils rsync ];
+
+  patchPhase = ''
+    SCRIPTS=(
+      src/*.sh
+      src/gerbil/gx?
+      src/gerbil/runtime/build.scm
+      src/lang/build*ss
+      src/std/build*.ss
+      src/std/run-tests.ss
+      src/std/web/fastcgi-test.ss
+      src/std/web/rack-test.ss
+      src/tutorial/lang/build.ss
+    )
+    for f in "''${SCRIPTS[@]}" ; do
+      substituteInPlace "$f" --replace '#!/usr/bin/env bash' '#!${bash}/bin/bash'
+      substituteInPlace "$f" --replace '#!/usr/bin/env gsi-script' '#!${gambit}/bin/gsi-script'
+      substituteInPlace "$f" --replace '#!/usr/bin/env' '#!${coreutils}/bin/env'
+    done
+  '';
+
+  buildPhase = ''
+    ( cd src && sh build.sh )
+  '';
+
+  installPhase = ''
+    ( mkdir -p $out/
+      cp -fa bin lib etc doc $out/
+      cd $out/bin
+      for f in "''${SCRIPTS[@]}" ; do
+        substituteInPlace gxc --replace "${coreutils}/bin/env gxi" "$out/bin/gxi"
+      done
+      ( echo '#!${bash}/bin/bash -e'
+        echo "GERBIL_HOME=$out"
+        echo 'export GERBIL_HOME'
+        echo 'case "$1" in -:*) GSIOPTIONS=$1 ; shift ;; esac'
+        echo 'if [[ $# = 0 ]] ; then '
+        echo '  ${gambit}/bin/gsi $GSIOPTIONS $GERBIL_HOME/lib/gxi-init $GERBIL_HOME/lib/gxi-interactive - ;'
+        echo 'else'
+        echo '  ${gambit}/bin/gsi $GSIOPTIONS $GERBIL_HOME/lib/gxi-init "$@"'
+        echo 'fi' ) > $out/bin/gxi
+    )
+  '';
+
+  dontStrip = true;
+  #dontFixup = true;
+
+  meta = {
+    description = "Gerbil";
+    homepage    = "https://github.com/vyzo/gerbil";
+    license     = stdenv.lib.licenses.lgpl2;
+    platforms   = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ fare ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4655c98c2e1a..bb2c86d9bc31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5010,6 +5010,7 @@ with pkgs;
   fpc = callPackage ../development/compilers/fpc { };
 
   gambit = callPackage ../development/compilers/gambit { };
+  gerbil = callPackage ../development/compilers/gerbil { };
 
   gcc = gcc5;
   gcc-unwrapped = gcc.cc;
