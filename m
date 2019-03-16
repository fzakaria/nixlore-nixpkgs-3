From: "Brayden Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafx2: 2.4 -> 2.6
Date: Sat, 16 Mar 2019 03:53:20 +0000
Message-ID: <57739.patch.bcce81aae7f6@nixpkgs.nixlore.dev>
In-Reply-To: <57739@nixpkgs.nixlore.dev>
References: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739/commits/bcce81aae7f6296aa6e3896b76b403929a67044c
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recoil: init at 4.3.1
cito: init at 0.4 and Git HEAD

These extra packages allow for a more comprehensive build from source
for GrafX2.
---
 pkgs/applications/graphics/grafx2/default.nix | 159 ++++++++++++++++--
 pkgs/development/compilers/cito/0.4.nix       |   7 +
 pkgs/development/compilers/cito/generic.nix   |  40 +++++
 pkgs/development/compilers/cito/git.nix       |   9 +
 pkgs/development/libraries/recoil/default.nix |  84 +++++++++
 pkgs/top-level/all-packages.nix               |  13 +-
 6 files changed, 296 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/compilers/cito/0.4.nix
 create mode 100644 pkgs/development/compilers/cito/generic.nix
 create mode 100644 pkgs/development/compilers/cito/git.nix
 create mode 100644 pkgs/development/libraries/recoil/default.nix

diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
index b1580d73b641..5c1a24526e8a 100644
--- a/pkgs/applications/graphics/grafx2/default.nix
+++ b/pkgs/applications/graphics/grafx2/default.nix
@@ -1,29 +1,158 @@
-{ stdenv, fetchurl, SDL, SDL_image, SDL_ttf, zlib, libpng, pkgconfig, lua5 }:
+{ stdenv, fetchFromGitLab
+, libiconv, zlib
+, pkgconfig
 
-stdenv.mkDerivation rec {
+, sdl2Support ? true
+, SDL2 ? null, SDL2_image ? null
+, sdlSupport ? false
+, SDL ? null, SDL_image ? null
+, windowsSupport ? stdenv.targetPlatform.isWindows
+, x11Support ? stdenv.targetPlatform.isUnix
+, libX11 ? null
+
+, joystickSupport ? false
+, layersSupport ? true
+, luaSupport ? true, lua ? null
+, pngSupport ? true, libpng ? null
+, recoilSupport ? true, recoil ? null
+, tiffSupport ? true, libtiff ? null
+, ttfSupport ? true, freetype ? null, fontconfig ? null
+, SDL_ttf ? null, SDL2_ttf ? null
+}:
+
+assert sdl2Support -> !sdlSupport;
+assert sdl2Support -> SDL != null && SDL_image != null;
+
+assert sdlSupport -> !sdl2Support;
+assert sdlSupport -> SDL2 != null && SDL2_image != null;
+
+assert x11Support -> libX11 != null;
+
+assert luaSupport -> lua != null;
+assert pngSupport -> libpng != null;
+assert recoilSupport -> recoil != null;
+assert tiffSupport -> libtiff != null;
+
+assert ttfSupport -> freetype != null && fontconfig != null &&
+  (sdlSupport && SDL_ttf != null || sdl2Support && SDL2_ttf != null);
+
+let
+  inherit (stdenv) lib targetPlatform;
+  inherit (lib) optional optionals;
+
+  multimediaApi = if windowsSupport then "win32"
+    else if sdl2Support then "sdl2"
+    else if sdlSupport then "sdl"
+    else if x11Support then "x11"
+    else throw "No multimedia API yet available.";
 
-  version = "2.4.2035";
+  sdl = if sdl2Support then {
+    SDL = SDL2;
+    SDL_image = SDL2_image;
+    SDL_ttf = SDL2_ttf;
+  } else if sdlSupport then {
+    inherit SDL SDL_image SDL_ttf;
+  } else null;
+  isSDL = sdl != null;
+in
+
+stdenv.mkDerivation rec {
   name = "grafx2-${version}";
+  version = "2.6";
 
-  src = fetchurl {
-    url = "https://grafx2.googlecode.com/files/${name}-src.tgz";
-    sha256 = "0svsy6rqmdj11b400c242i2ixihyz0hds0dgicqz6g6dcgmcl62q";
+  src = fetchFromGitLab {
+    owner = "Grafx2";
+    repo = "grafx2";
+    rev = "5d8c61e41011a8106359343243e1050af4e7fd1f";
+    sha256 = "1z8qjq07y4sf2kpc1b98dwxzbmpp3ayyyhc5bbnnx60j3xzbw851";
+    postFetch = ''
+      (cd $out
+      # remember to update along with rev from a git checkout
+      # GIT_REVISION=$(git rev-list --count 1af8c74f53110e349d8f0d19b14599281913f71f..)
+      # GIT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
+      GIT_REVISION=2475
+      GIT_BRANCH=master
+      if [[ GIT_BRANCH != master ]]; then
+        GIT_REVISION=$GIT_REVISION-$GIT_BRANCH
+      fi
+      echo "const char SVN_revision[]=\"$GIT_REVISION\";" > src/version.c)
+    '';
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ SDL SDL_image SDL_ttf libpng zlib lua5 ];
+  buildInputs = [ libiconv zlib ] ++
+    (optionals isSDL [ sdl.SDL sdl.SDL_image ]) ++
+    (optional x11Support libX11) ++
+    (optional luaSupport lua) ++
+    (optional pngSupport libpng) ++
+    (optional recoilSupport recoil.dev) ++
+    (optional tiffSupport libtiff) ++
+    (optionals ttfSupport [ freetype fontconfig sdl.SDL_ttf ]);
+
+  postPatch = let
+    recoilVer = recoil.dev.version;
+  in ''
+    ln -s ${recoil.dev}/include/recoil.h src
+    ln -s ${recoil.dev}/src/recoil.c src
+    mkdir -p 3rdparty/recoil-${recoilVer}
+    ln -s ${recoil.dev}/src/recoil.c 3rdparty/recoil-${recoilVer}
+  '';
+
+  buildFlags = [ "grafx2" "htmldoc" ];
+
+  makeFlags = [ "PREFIX=$(out)" "API=${multimediaApi}" ] ++
+    (optional (!x11Support) "NO_X11=1") ++
+    (optional joystickSupport "USE_JOYSTICK=1") ++
+    (optional (!layersSupport) "NOLAYERS=1") ++
+    (optional (!luaSupport) "NOLUA=1") ++
+    (optional (!pngSupport) "__no_pnglib__=1") ++
+    (optional (!recoilSupport) "NORECOIL=1") ++
+    (optional (!tiffSupport) "__no_tifflib__=1") ++
+    (optional (!ttfSupport) "NOTTF=1");
+
+  installPhase = ''
+    runHook preInstall
+
+    if [ -n "$prefix" ]; then
+        mkdir -p "$prefix"
+    fi
+
+    # Old bash empty array hack
+    # shellcheck disable=SC2086
+    local flagsArray=(
+        $makeFlags ''${makeFlagsArray+"''${makeFlagsArray[@]}"}
+        $installFlags ''${installFlagsArray+"''${installFlagsArray[@]}"}
+        ''${installTargets:-install}
+    )
+
+    echoCmd 'install flags' "''${flagsArray[@]}"
+    (cd src && make Makefile "''${flagsArray[@]}")
+    unset flagsArray
 
-  preBuild = "cd src";
+    runHook postInstall
+  '';
 
-  preInstall = '' mkdir -p "$out" '';
+  postInstall = ''
+    mkdir -p $out/share/doc/grafx2
+    cp -rt $out/share/doc/grafx2 doc/html/*
+  '';
 
-  installPhase = ''make install prefix="$out"'';
+  preFixup = ''
+    mv $out/bin/grafx2{-${multimediaApi},}
+  '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Bitmap paint program inspired by the Amiga programs Deluxe Paint and Brilliance";
-    homepage = http://pulkomandy.tk/projects/GrafX2;
-    license = stdenv.lib.licenses.gpl2;
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    maintainers = [ stdenv.lib.maintainers.zoomulator ];
+    longDescription = ''
+      GrafX2 is a bitmap paint program inspired by the Amiga programs Deluxe
+      Paint and Brilliance. Specialized in 256-color drawing, it includes a very
+      large number of tools and effects that make it particularly suitable for
+      pixel art, game graphics, and generally any detailed graphics painted with a
+      mouse.
+    '';
+    homepage = http://grafx2.tk;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ bb010g zoomulator ];
+    platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/development/compilers/cito/0.4.nix b/pkgs/development/compilers/cito/0.4.nix
new file mode 100644
index 000000000000..ed5774a220c0
--- /dev/null
+++ b/pkgs/development/compilers/cito/0.4.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+
+callPackage ./generic.nix rec {
+  version = "0.4.0";
+  nameVersion = "04";
+  sha256 = "1csjn7n33jvjsgi47q74agxmn713m4w3sm10y0h58c4zy93jhg42";
+}
diff --git a/pkgs/development/compilers/cito/generic.nix b/pkgs/development/compilers/cito/generic.nix
new file mode 100644
index 000000000000..02148d350a04
--- /dev/null
+++ b/pkgs/development/compilers/cito/generic.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchgit
+, mono
+, imagemagick
+, version, nameVersion, rev ? null, sha256 }:
+
+stdenv.mkDerivation rec {
+  name = "cito-${version}";
+  inherit version;
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/cito/code";
+    rev = if rev != null then rev else "cito-${version}";
+    name = "cito-${nameVersion}";
+    inherit sha256;
+  };
+
+  nativeBuildInputs = [ imagemagick ];
+  buildInputs = [ mono ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace /usr/bin/mono ${mono}/bin/mono
+  '';
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "Translator from Ć to C, Java, C#, JavaScript, ActionScript, Perl and D";
+    longDescription = ''
+      cito automatically translates the Ć programming language to C, Java, C#,
+      JavaScript, ActionScript, Perl and D. Ć is a new language, aimed at
+      crafting portable programming libraries, with syntax akin to C#. The
+      translated code is lightweight (no virtual machine, emulation nor large
+      runtime), human-readable and fits well the target language (including
+      naming conventions and documentation comments).
+    '';
+    homepage = http://cito.sourceforge.net/;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bb010g ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/development/compilers/cito/git.nix b/pkgs/development/compilers/cito/git.nix
new file mode 100644
index 000000000000..a8bf1cc8d0d7
--- /dev/null
+++ b/pkgs/development/compilers/cito/git.nix
@@ -0,0 +1,9 @@
+{ callPackage }:
+
+callPackage ./generic.nix rec {
+  version = "git";
+  nameVersion = "git";
+  rev = "8cd935ed76e8ecfc1cb93b7f31e438fd7017ea00";
+  sha256 = "0gz3k7xxmc00533phy9rdffg7qq68s0nlmm47rym1z2s0w0q1irx";
+}
+
diff --git a/pkgs/development/libraries/recoil/default.nix b/pkgs/development/libraries/recoil/default.nix
new file mode 100644
index 000000000000..2b17f416b6ac
--- /dev/null
+++ b/pkgs/development/libraries/recoil/default.nix
@@ -0,0 +1,84 @@
+{ stdenv, fetchgit
+, libpng
+, cito, libxslt
+, magickSupport ? true, imagemagick
+, perl, XMLDOM }:
+
+let inherit (stdenv) lib; in
+
+stdenv.mkDerivation rec {
+  name = "recoil-${version}";
+  version = "4.3.1";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/recoil/code";
+    rev = "recoil-${version}";
+    name = "recoil";
+    sha256 = "1xnz256dzvm05s0hhqc5s2rkgvsk5dgnjd8ddw5fw1j3v63ssl23";
+  };
+
+  outputs = [ "bin" "man" "dev" "out" ];
+
+  nativeBuildInputs = [
+    cito libxslt.bin
+  ] ++ (lib.optionals magickSupport [
+    perl XMLDOM
+  ]);
+  buildInputs = [ libpng ] ++ (lib.optional magickSupport imagemagick);
+
+  postPatch = lib.optionalString magickSupport ''
+    substituteInPlace Makefile \
+      --replace \
+        '$(wildcard $(MAGICK_PREFIX)/lib/ImageMagick-$(word 1,$(MAGICK_VERSION))/modules-$(word 2,$(MAGICK_VERSION))/coders)' \
+        '$(out)/lib/ImageMagick-$(word 1,$(MAGICK_VERSION))/modules-$(word 2,$(MAGICK_VERSION))/coders' \
+      --replace ') imagemagick/recoilmagick.c' ') -I. imagemagick/recoilmagick.c'
+    cp -r --no-preserve mode,ownership ${imagemagick.src} imagemagick_src
+    cp -r --no-preserve mode,ownership ${imagemagick}/etc/ImageMagick-* fake_magick_config
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)" "BUILDING_PACKAGE=yes"
+  ] ++ (lib.optionals magickSupport [
+    "MAGICK_INCLUDE_PATH=imagemagick_src"
+    "MAGICK_CONFIG_PATH=fake_magick_config"
+  ]);
+
+  preFixup = ''
+    mkdir -p $bin/bin
+    mv -t $bin/bin $out/bin/*
+    rmdir $out/bin
+
+    mkdir -p $man/share
+    mv -t $man/share $out/share/man
+    mkdir -p $bin/share
+    mv -t $bin/share $out/share/{mime,thumbnailers}
+    rmdir $out/share
+
+    mkdir -p $out/share/doc/recoil
+    cp fake_magick_config/coder.xml $out/share/doc/recoil/imagemagick-coder.xml
+
+    mkdir -p $bin/lib
+    mv -t $bin/lib $out/lib/ImageMagick-*
+    rmdir $out/lib
+
+    mkdir -p $dev/{include,src}
+    cp -t $dev/include recoil.h
+    cp -t $dev/src recoil.c
+  '';
+
+  meta = with lib; {
+    description = "Retro Computer Image Library";
+    longDescription = ''
+      Retro Computer Image Library decodes Amiga, Amstrad CPC, Apple II, Atari
+      8-bit, Atari Portfolio, Atari ST/TT/Falcon, BBC Micro, Commodore 16,
+      Commodore 64, Commodore 128, Macintosh 128K, MSX, NEC PC-88, NEC PC-98,
+      Oric, SAM Coupe, Sharp X68000, Timex 2048, TRS-80, TRS-80 Color Computer,
+      ZX81 and ZX Spectrum picture formats. The project contains a simple
+      viewer, plug-ins for general-purpose image viewers and editors, and an
+      everything-to-png converter.
+    '';
+    homepage = http://recoil.sourceforge.net/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ bb010g ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba790b9273a..52de488432ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3155,7 +3155,10 @@ in
 
   gptfdisk = callPackage ../tools/system/gptfdisk { };
 
-  grafx2 = callPackage ../applications/graphics/grafx2 {};
+  grafx2 = callPackage ../applications/graphics/grafx2 {
+    lua = lua5_2;
+    inherit (xorg) libX11;
+  };
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
@@ -5155,6 +5158,11 @@ in
 
   pywal = with python3Packages; toPythonApplication pywal;
 
+  recoil = callPackage ../development/libraries/recoil {
+    cito = cito-git;
+    inherit (perlPackages) XMLDOM;
+  };
+
   remarshal = callPackage ../development/tools/remarshal { };
 
   rig = callPackage ../tools/misc/rig { };
@@ -6771,6 +6779,9 @@ in
 
   binaryen = callPackage ../development/compilers/binaryen { };
 
+  cito = callPackage ../development/compilers/cito/0.4.nix { };
+  cito-git = callPackage ../development/compilers/cito/git.nix { };
+
   colm = callPackage ../development/compilers/colm { };
 
   chickenPackages_4 = callPackage ../development/compilers/chicken/4 { };
