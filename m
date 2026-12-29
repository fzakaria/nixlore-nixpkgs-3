From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djgpp_{i586,i686}: rename to djgpp-i586 and djgpp-i686
Date: Tue, 29 Dec 2026 12:47:51 +0000
Message-ID: <608919.patch.26e8a06fc88d@nixpkgs.nixlore.dev>
In-Reply-To: <608919@nixpkgs.nixlore.dev>
References: <608919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608919/commits/26e8a06fc88d665c87812974e88bd67aad9c382b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add alises
- change pname to djgpp-i586
- add overrideAttrs to override djgpp-i586 to djgpp-i686 in djgpp-i686
- add strictDeps and structuredAttrs to satisfy nixpkgs-vet
---
 pkgs/by-name/dj/djgpp-i586/package.nix | 115 +++++++++++++++++++++++++
 pkgs/by-name/dj/djgpp-i586/sources.nix |  82 ++++++++++++++++++
 pkgs/by-name/dj/djgpp-i686/package.nix |  13 +++
 pkgs/by-name/dj/djgpp_i586/package.nix | 108 -----------------------
 pkgs/by-name/dj/djgpp_i586/sources.nix |  82 ------------------
 pkgs/by-name/dj/djgpp_i686/package.nix |  10 ---
 pkgs/top-level/aliases.nix             |   4 +-
 7 files changed, 213 insertions(+), 201 deletions(-)
 create mode 100644 pkgs/by-name/dj/djgpp-i586/package.nix
 create mode 100644 pkgs/by-name/dj/djgpp-i586/sources.nix
 create mode 100644 pkgs/by-name/dj/djgpp-i686/package.nix
 delete mode 100644 pkgs/by-name/dj/djgpp_i586/package.nix
 delete mode 100644 pkgs/by-name/dj/djgpp_i586/sources.nix
 delete mode 100644 pkgs/by-name/dj/djgpp_i686/package.nix

diff --git a/pkgs/by-name/dj/djgpp-i586/package.nix b/pkgs/by-name/dj/djgpp-i586/package.nix
new file mode 100644
index 000000000000..9e945fd0dfcd
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp-i586/package.nix
@@ -0,0 +1,115 @@
+{
+  bison,
+  buildPackages,
+  curl,
+  fetchFromGitHub,
+  fetchurl,
+  file,
+  flex,
+  targetArchitecture ? "i586",
+  lib,
+  makeWrapper,
+  perl,
+  gcc14Stdenv,
+  texinfo,
+  unzip,
+  which,
+  gcc14,
+  zlib,
+}:
+
+let
+  s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
+in
+assert lib.elem targetArchitecture [
+  "i586"
+  "i686"
+];
+gcc14Stdenv.mkDerivation (finalAttrs: {
+  pname = "djgpp-i586";
+  version = s.gccVersion;
+  src = s.src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patchPhase = ''
+    runHook prePatch
+    for f in "build-djgpp.sh" "script/${finalAttrs.version}" "setenv/copyfile.sh"; do
+      substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
+    done
+  ''
+  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
+  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
+  # to patch after it extracts
+
+  + lib.optionalString (targetArchitecture == "i686") ''
+    sed -i 's/i586/i686/g' setenv/setenv script/${finalAttrs.version}
+    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${finalAttrs.version}
+  ''
+  + ''
+    runHook postPatch
+  '';
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-std=gnu89 -I${lib.getDev zlib}/include";
+    NIX_LDFLAGS = "-L${lib.getLib zlib}/lib";
+  };
+
+  nativeBuildInputs = [
+    bison
+    curl
+    file
+    flex
+    gcc14
+    makeWrapper
+    perl
+    texinfo
+    unzip
+    which
+    zlib
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  # stripping breaks static libs, causing this when you attempt to compile a binary:
+  # error adding symbols: Archive has no index; run ranlib to add one
+  dontStrip = true;
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir download; pushd download
+    ln -s "${s.autoconf}"   "${s.autoconf.name}"
+    ln -s "${s.automake}"   "${s.automake.name}"
+    ln -s "${s.binutils}"   "${s.binutils.name}"
+    ln -s "${s.djcrossgcc}" "${s.djcrossgcc.name}"
+    ln -s "${s.djcrx}"      "${s.djcrx.name}"
+    ln -s "${s.djdev}"      "${s.djdev.name}"
+    ln -s "${s.djlsr}"      "${s.djlsr.name}"
+    ln -s "${s.gcc}"        "${s.gcc.name}"
+    ln -s "${s.gmp}"        "${s.gmp.name}"
+    ln -s "${s.mpc}"        "${s.mpc.name}"
+    ln -s "${s.mpfr}"       "${s.mpfr.name}"
+    popd
+    DJGPP_PREFIX=$out ./build-djgpp.sh ${finalAttrs.version}
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    for f in dxegen dxe3gen dxe3res exe2coff stubify; do
+      cp -v "$out/${targetArchitecture}-pc-msdosdjgpp/bin/$f" "$out/bin"
+    done
+
+    for f in dxegen dxe3gen; do
+      wrapProgram $out/bin/$f --set DJDIR $out
+    done
+  '';
+
+  meta = {
+    description = "Complete 32-bit GNU-based development system for Intel x86 PCs running DOS";
+    homepage = "https://www.delorie.com/djgpp/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ hughobrien ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/dj/djgpp-i586/sources.nix b/pkgs/by-name/dj/djgpp-i586/sources.nix
new file mode 100644
index 000000000000..a17e34132506
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp-i586/sources.nix
@@ -0,0 +1,82 @@
+let
+  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0
+  gccVersion = "12.2.0";
+  binutilsVersion = "230";
+  djcrxVersion = "205";
+  djlsrVersion = "205";
+  djdevVersion = "205";
+  gmpVersion = "6.2.1";
+  mpfrVersion = "4.1.0";
+  mpcVersion = "1.2.1";
+  autoconfVersion = "2.69";
+  automakeVersion = "1.15.1";
+  djgppFtpMirror = "https://www.mirrorservice.org/sites/ftp.delorie.com/pub";
+  gnuFtpMirror = "https://www.mirrorservice.org/sites/ftp.gnu.org/gnu";
+in
+{ fetchFromGitHub, fetchurl }:
+{
+  inherit gccVersion;
+
+  src = fetchFromGitHub {
+    owner = "andrewwutw";
+    repo = "build-djgpp";
+    rev = "0dc28365825f853c3cc6ad0d8f10f8570bed5828";
+    hash = "sha256-L7ROTbnd/Ry/E9cP0N+l0y0cUzkkbC5B2aU9/r3rLQg=";
+  };
+
+  autoconf = fetchurl {
+    url = "${gnuFtpMirror}/autoconf/autoconf-${autoconfVersion}.tar.xz";
+    hash = "sha256-ZOvOyfisWySHElqGp3YNJZGsnh09vVlIljP53mKldoQ=";
+  };
+
+  automake = fetchurl {
+    url = "${gnuFtpMirror}/Automake/automake-${automakeVersion}.tar.xz";
+    hash = "sha256-r2ujkUIiBofFAPebSqLxgdmyTk+NjsSXzqS6JsZL7a8=";
+  };
+
+  binutils = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/deleted/v2gnu/bnu${binutilsVersion}s.zip";
+    hash = "sha256-DSFQyFvswmP5/qYXbesFmUJ9tqEFJpILb0mGclfpXX0=";
+  };
+
+  djcrossgcc = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/rpms/djcross-gcc-${gccVersion}/djcross-gcc-${gccVersion}.tar.bz2";
+    hash = "sha256-UL+wkeNv3LCQog0JigShIyBM7qJRqvN58Zitmti/BZM=";
+  };
+
+  djcrx = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djcrx${djcrxVersion}.zip";
+    hash = "sha256-IidO2NXuV898zxYfXhaE/RwBkgaHJKfTThveFoBBymA=";
+  };
+
+  djdev = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djdev${djdevVersion}.zip";
+    hash = "sha256-RVfftsFh0yZoCuX6cfAJisSUJaGxG5CgILgxYutwXdo=";
+  };
+
+  djlsr = fetchurl {
+    url = "${djgppFtpMirror}/djgpp/current/v2/djlsr${djlsrVersion}.zip";
+    hash = "sha256-gGkLbkT/i8bGCB/KH0+uuhWRxEkLdu8OyLNYR7ql3uo=";
+  };
+
+  gcc = fetchurl {
+    url = "${gnuFtpMirror}/gcc/gcc-${gccVersion}/gcc-${gccVersion}.tar.xz";
+    hash = "sha256-5UnPnPNZSgDie2WJ1DItcOByDN0hPzm+tBgeBpJiMP8=";
+  };
+
+  gmp = fetchurl {
+    url = "${gnuFtpMirror}/gmp/gmp-${gmpVersion}.tar.xz";
+    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
+  };
+
+  mpc = fetchurl {
+    url = "${gnuFtpMirror}/mpc/mpc-${mpcVersion}.tar.gz";
+    hash = "sha256-F1A9LDld/PEGtiLcFCaDwRmUMdCVNnxqrLpu7DA0BFk=";
+  };
+
+  mpfr = fetchurl {
+    url = "${gnuFtpMirror}/mpfr/mpfr-${mpfrVersion}.tar.xz";
+    hash = "sha256-DJij8XMv9spOppBVIHnanFl4ctMOluwoQU7iPJVVin8=";
+  };
+
+}
diff --git a/pkgs/by-name/dj/djgpp-i686/package.nix b/pkgs/by-name/dj/djgpp-i686/package.nix
new file mode 100644
index 000000000000..381cf3786a78
--- /dev/null
+++ b/pkgs/by-name/dj/djgpp-i686/package.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  djgpp-i586,
+}:
+
+lib.lowPrio (
+  (djgpp-i586.override {
+    targetArchitecture = "i686";
+  }).overrideAttrs
+    {
+      pname = "djgpp-i686";
+    }
+)
diff --git a/pkgs/by-name/dj/djgpp_i586/package.nix b/pkgs/by-name/dj/djgpp_i586/package.nix
deleted file mode 100644
index 06732e2ab1ac..000000000000
--- a/pkgs/by-name/dj/djgpp_i586/package.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  bison,
-  buildPackages,
-  curl,
-  fetchFromGitHub,
-  fetchurl,
-  file,
-  flex,
-  targetArchitecture ? "i586",
-  lib,
-  makeWrapper,
-  perl,
-  gcc14Stdenv,
-  texinfo,
-  unzip,
-  which,
-}:
-
-let
-  s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
-in
-assert lib.elem targetArchitecture [
-  "i586"
-  "i686"
-];
-gcc14Stdenv.mkDerivation (finalAttrs: {
-  pname = "djgpp";
-  version = s.gccVersion;
-  src = s.src;
-
-  patchPhase = ''
-    runHook prePatch
-    for f in "build-djgpp.sh" "script/${finalAttrs.version}" "setenv/copyfile.sh"; do
-      substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
-    done
-  ''
-  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
-  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
-  # to patch after it extracts
-
-  + lib.optionalString (targetArchitecture == "i686") ''
-    sed -i 's/i586/i686/g' setenv/setenv script/${finalAttrs.version}
-    sed -i '/Building DXE tools./a sed -i "s/i586/i686/g" src/makefile.def src/dxe/makefile.dxe' script/${finalAttrs.version}
-  ''
-  + ''
-    runHook postPatch
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = [
-    bison
-    curl
-    file
-    flex
-    perl
-    texinfo
-    unzip
-    which
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  # stripping breaks static libs, causing this when you attempt to compile a binary:
-  # error adding symbols: Archive has no index; run ranlib to add one
-  dontStrip = true;
-
-  buildPhase = ''
-    runHook preBuild
-    mkdir download; pushd download
-    ln -s "${s.autoconf}"   "${s.autoconf.name}"
-    ln -s "${s.automake}"   "${s.automake.name}"
-    ln -s "${s.binutils}"   "${s.binutils.name}"
-    ln -s "${s.djcrossgcc}" "${s.djcrossgcc.name}"
-    ln -s "${s.djcrx}"      "${s.djcrx.name}"
-    ln -s "${s.djdev}"      "${s.djdev.name}"
-    ln -s "${s.djlsr}"      "${s.djlsr.name}"
-    ln -s "${s.gcc}"        "${s.gcc.name}"
-    ln -s "${s.gmp}"        "${s.gmp.name}"
-    ln -s "${s.mpc}"        "${s.mpc.name}"
-    ln -s "${s.mpfr}"       "${s.mpfr.name}"
-    popd
-    DJGPP_PREFIX=$out ./build-djgpp.sh ${finalAttrs.version}
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    for f in dxegen dxe3gen dxe3res exe2coff stubify; do
-      cp -v "$out/${targetArchitecture}-pc-msdosdjgpp/bin/$f" "$out/bin"
-    done
-
-    for f in dxegen dxe3gen; do
-      wrapProgram $out/bin/$f --set DJDIR $out
-    done
-  '';
-
-  meta = {
-    description = "Complete 32-bit GNU-based development system for Intel x86 PCs running DOS";
-    homepage = "https://www.delorie.com/djgpp/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/dj/djgpp_i586/sources.nix b/pkgs/by-name/dj/djgpp_i586/sources.nix
deleted file mode 100644
index a17e34132506..000000000000
--- a/pkgs/by-name/dj/djgpp_i586/sources.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-let
-  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0
-  gccVersion = "12.2.0";
-  binutilsVersion = "230";
-  djcrxVersion = "205";
-  djlsrVersion = "205";
-  djdevVersion = "205";
-  gmpVersion = "6.2.1";
-  mpfrVersion = "4.1.0";
-  mpcVersion = "1.2.1";
-  autoconfVersion = "2.69";
-  automakeVersion = "1.15.1";
-  djgppFtpMirror = "https://www.mirrorservice.org/sites/ftp.delorie.com/pub";
-  gnuFtpMirror = "https://www.mirrorservice.org/sites/ftp.gnu.org/gnu";
-in
-{ fetchFromGitHub, fetchurl }:
-{
-  inherit gccVersion;
-
-  src = fetchFromGitHub {
-    owner = "andrewwutw";
-    repo = "build-djgpp";
-    rev = "0dc28365825f853c3cc6ad0d8f10f8570bed5828";
-    hash = "sha256-L7ROTbnd/Ry/E9cP0N+l0y0cUzkkbC5B2aU9/r3rLQg=";
-  };
-
-  autoconf = fetchurl {
-    url = "${gnuFtpMirror}/autoconf/autoconf-${autoconfVersion}.tar.xz";
-    hash = "sha256-ZOvOyfisWySHElqGp3YNJZGsnh09vVlIljP53mKldoQ=";
-  };
-
-  automake = fetchurl {
-    url = "${gnuFtpMirror}/Automake/automake-${automakeVersion}.tar.xz";
-    hash = "sha256-r2ujkUIiBofFAPebSqLxgdmyTk+NjsSXzqS6JsZL7a8=";
-  };
-
-  binutils = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/deleted/v2gnu/bnu${binutilsVersion}s.zip";
-    hash = "sha256-DSFQyFvswmP5/qYXbesFmUJ9tqEFJpILb0mGclfpXX0=";
-  };
-
-  djcrossgcc = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/rpms/djcross-gcc-${gccVersion}/djcross-gcc-${gccVersion}.tar.bz2";
-    hash = "sha256-UL+wkeNv3LCQog0JigShIyBM7qJRqvN58Zitmti/BZM=";
-  };
-
-  djcrx = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djcrx${djcrxVersion}.zip";
-    hash = "sha256-IidO2NXuV898zxYfXhaE/RwBkgaHJKfTThveFoBBymA=";
-  };
-
-  djdev = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djdev${djdevVersion}.zip";
-    hash = "sha256-RVfftsFh0yZoCuX6cfAJisSUJaGxG5CgILgxYutwXdo=";
-  };
-
-  djlsr = fetchurl {
-    url = "${djgppFtpMirror}/djgpp/current/v2/djlsr${djlsrVersion}.zip";
-    hash = "sha256-gGkLbkT/i8bGCB/KH0+uuhWRxEkLdu8OyLNYR7ql3uo=";
-  };
-
-  gcc = fetchurl {
-    url = "${gnuFtpMirror}/gcc/gcc-${gccVersion}/gcc-${gccVersion}.tar.xz";
-    hash = "sha256-5UnPnPNZSgDie2WJ1DItcOByDN0hPzm+tBgeBpJiMP8=";
-  };
-
-  gmp = fetchurl {
-    url = "${gnuFtpMirror}/gmp/gmp-${gmpVersion}.tar.xz";
-    hash = "sha256-/UgpkSzd0S+EGBw0Ucx1K+IkZD6H+sSXtp7d2txJtPI=";
-  };
-
-  mpc = fetchurl {
-    url = "${gnuFtpMirror}/mpc/mpc-${mpcVersion}.tar.gz";
-    hash = "sha256-F1A9LDld/PEGtiLcFCaDwRmUMdCVNnxqrLpu7DA0BFk=";
-  };
-
-  mpfr = fetchurl {
-    url = "${gnuFtpMirror}/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-DJij8XMv9spOppBVIHnanFl4ctMOluwoQU7iPJVVin8=";
-  };
-
-}
diff --git a/pkgs/by-name/dj/djgpp_i686/package.nix b/pkgs/by-name/dj/djgpp_i686/package.nix
deleted file mode 100644
index 06478cc7a8a8..000000000000
--- a/pkgs/by-name/dj/djgpp_i686/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  lib,
-  djgpp_i586,
-}:
-
-lib.lowPrio (
-  djgpp_i586.override {
-    targetArchitecture = "i686";
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 728d84562df5..8a66ea980360 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -779,7 +779,9 @@ mapAliases {
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
   distant = throw "'distant' has been removed as it is no longer maintained"; # Added 2026-12-21
-  djgpp = warnAlias "'djgpp' has been renamed to 'djgpp_i586'" djgpp_i586; # Added 2026-12-27
+  djgpp = warnAlias "'djgpp' has been renamed to 'djgpp-i586'" djgpp-i586; # Added 2026-12-27
+  djgpp_i586 = warnAlias "'djgpp_i586' has been renamed to 'djgpp-i586'" djgpp-i586; # Added 2026-12-27
+  djgpp_i686 = warnAlias "'djgpp_i686' has been renamed to 'djgpp-i686'" djgpp-i686; # Added 2026-12-27
   djmount = throw "'djmount' has been removed as it is no longer maintained"; # Added 2026-05-19
   djvu2pdf = throw "'djvu2pdf' has been removed as it was unmaintained"; # Added 2026-09-20
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
