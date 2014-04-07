From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] Remove uqm
Date: Mon, 07 Apr 2014 14:14:10 +0000
Message-ID: <2160.patch.e0d0f56a543e@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/e0d0f56a543e1b71bcd3358cad92c4a52ffa4ec4
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/games/uqm/3dovideo.nix       |  63 -----------------
 pkgs/games/uqm/default.nix        | 108 ------------------------------
 pkgs/top-level/all-packages.nix   |   2 -
 pkgs/top-level/release-python.nix |   1 -
 4 files changed, 174 deletions(-)
 delete mode 100644 pkgs/games/uqm/3dovideo.nix
 delete mode 100644 pkgs/games/uqm/default.nix

diff --git a/pkgs/games/uqm/3dovideo.nix b/pkgs/games/uqm/3dovideo.nix
deleted file mode 100644
index c52cc5ed879c..000000000000
--- a/pkgs/games/uqm/3dovideo.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ stdenv, requireFile, writeText, fetchurl, haskellPackages }:
-
-with stdenv.lib;
-
-let
-  makeSpin = num: let
-    padded = (optionalString (lessThan num 10) "0") + toString num;
-  in "slides.spins.${padded} = 3DOVID:" +
-     "addons/3dovideo/spins/ship${padded}.duk:" +
-     "addons/3dovideo/spins/spin.aif:" +
-     "addons/3dovideo/spins/ship${padded}.aif:89";
-
-  videoRMP = writeText "3dovideo.rmp" (''
-    slides.ending = 3DOVID:addons/3dovideo/ending/victory.duk
-    slides.intro = 3DOVID:addons/3dovideo/intro/intro.duk
-  '' + concatMapStrings makeSpin (range 0 24));
-
-  helper = with haskellPackages; cabal.mkDerivation (self: {
-    pname = "uqm3donix";
-    version = "0.1.0.0";
-
-    src = fetchurl {
-      url = "https://github.com/aszlig/uqm3donix/archive/v0.1.0.0.tar.gz";
-      sha256 = "0d40gpc3bqkw68varjxwgbdzxw0dvwqksijmvij5ixmlcspbjgvb";
-    };
-
-    isLibrary = false;
-    isExecutable = true;
-
-    buildDepends = [ binary filepath tar ];
-
-    meta = {
-      description = "Extract video files from a Star Control II 3DO image";
-      license = self.stdenv.lib.licenses.bsd3;
-      platforms = self.ghc.meta.platforms;
-    };
-  });
-
-in stdenv.mkDerivation {
-  name = "uqm-3dovideo";
-
-  src = requireFile rec {
-    name = "videos.tar";
-    sha256 = "044h0cl69r0kc43vk4n0akk0prwzb7inq324h5yfqb38sd4zkds1";
-    message = ''
-      In order to get the intro and ending sequences from the 3DO version, you
-      need to have the original 3DO Star Control II CD. Create an image from the
-      CD and use uqm3donix* to extract a tarball with the videos from it. The
-      reason for this is because the 3DO uses its own proprietary disk format.
-
-      Save the file as videos.tar and use "nix-prefetch-url file://${name}" to
-      add it to the Nix store.
-
-      [*] ${helper}/bin/uqm3donix CDIMAGE ${name}
-    '';
-  };
-
-  buildCommand = ''
-    mkdir -vp "$out"
-    tar xf "$src" -C "$out" --strip-components=3
-    cp "${videoRMP}" "$out/3dovideo.rmp"
-  '';
-}
diff --git a/pkgs/games/uqm/default.nix b/pkgs/games/uqm/default.nix
deleted file mode 100644
index 07055c415585..000000000000
--- a/pkgs/games/uqm/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{ stdenv, fetchurl
-, pkgconfig, mesa
-, SDL, SDL_image, libpng, zlib, libvorbis, libogg, libmikmod, unzip
-
-, use3DOVideos ? false, requireFile ? null, writeText ? null
-, haskellPackages ? null
-
-, useRemixPacks ? false
-}:
-
-assert use3DOVideos -> requireFile != null && writeText != null
-                    && haskellPackages != null;
-
-with stdenv.lib;
-
-let
-  videos = import ./3dovideo.nix {
-    inherit stdenv requireFile writeText fetchurl haskellPackages;
-  };
-
-  remixPacks = imap (num: sha256: fetchurl rec {
-    name = "uqm-remix-disc${toString num}.uqm";
-    url = "mirror://sourceforge/sc2/${name}";
-    inherit sha256;
-  }) [
-    "1s470i6hm53l214f2rkrbp111q4jyvnxbzdziqg32ffr8m3nk5xn"
-    "1pmsq65k8gk4jcbyk3qjgi9yqlm0dlaimc2r8hz2fc9f2124gfvz"
-    "07g966ylvw9k5q9jdzqdczp7c5qv4s91xjlg4z5z27fgcs7rzn76"
-    "1l46k9aqlcp7d3fjkjb3n05cjfkxx8rjlypgqy0jmdx529vikj54"
-  ];
-
-in stdenv.mkDerivation rec {
-  name = "uqm-${version}";
-  version = "0.7.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/sc2/uqm-${version}-source.tgz";
-    sha256 = "08dj7fsvflxx69an6vpf3wx050mk0ycmdv401yffrrqbgxgmqsd3";
-  };
-
-  content = fetchurl {
-    url = "mirror://sourceforge/sc2/uqm-${version}-content.uqm";
-    sha256 = "1gx39ns698hyczd4nx73mr0z86bbi4q3h8sw3pxjh1lzla5xpxmq";
-  };
-
-  voice = fetchurl {
-    url = "mirror://sourceforge/sc2/uqm-${version}-voice.uqm";
-    sha256 = "0yf9ff5sxk229202gsa7ski6wn7a8hkjjyr1yr7mjdxsnh0zik5w";
-  };
-
-  music = fetchurl {
-    url = "mirror://sourceforge/sc2/uqm-${version}-3domusic.uqm";
-    sha256 = "10nbvcrr0lc0mxivxfkcbxnibwk3vwmamabrlvwdsjxd9pk8aw65";
-  };
-
-
- /* uses pthread_cancel(), which requires libgcc_s.so.1 to be
-    loadable at run-time. Adding the flag below ensures that the
-    library can be found. Obviously, though, this is a hack. */
-  NIX_LDFLAGS="-lgcc_s";
-
-  buildInputs = [SDL SDL_image libpng libvorbis libogg libmikmod unzip pkgconfig mesa];
-
-  postUnpack = ''
-    mkdir -p uqm-${version}/content/packages
-    mkdir -p uqm-${version}/content/addons
-    ln -s "$content" "uqm-${version}/content/packages/uqm-0.7.0-content.uqm"
-    ln -s "$music" "uqm-${version}/content/addons/uqm-0.7.0-3domusic.uqm"
-    ln -s "$voice" "uqm-${version}/content/addons/uqm-0.7.0-voice.uqm"
-  '' + optionalString useRemixPacks (concatMapStrings (disc: ''
-    ln -s "${disc}" "uqm-$version/content/addons/${disc.name}"
-  '') remixPacks) + optionalString use3DOVideos ''
-    ln -s "${videos}" "uqm-${version}/content/addons/3dovideo"
-  '';
-
-  /* uqm has a 'unique' build system with a root script incidentally called
- * 'build.sh'. */
-
-  configurePhase = ''
-    echo "INPUT_install_prefix_VALUE='$out'" >> config.state
-    echo "INPUT_install_bindir_VALUE='$out/bin'" >> config.state
-    echo "INPUT_install_libdir_VALUE='$out/lib'" >> config.state
-    echo "INPUT_install_sharedir_VALUE='$out/share'" >> config.state
-    PREFIX=$out ./build.sh uqm config
-  '';
-
-  buildPhase = ''
-    ./build.sh uqm
-  '';
-
-  installPhase = ''
-    ./build.sh uqm install
-    sed -i $out/bin/uqm -e "s%/usr/local/games/%$out%g"
-  '';
-
-  meta = {
-    description = "Remake of Star Control II";
-    longDescription = ''
-    The goals for the The Ur-Quan Masters project are:
-      - to bring Star Control II to modern platforms, thereby making a lot of people happy
-      - to make game translations easy, thereby making even more people happy
-      - to adapt the code so that people can more easily make their own spin-offs, thereby making zillions more people happy!
-    '';
-    homepage = http://sc2.sourceforge.net/;
-    license = "GPLv2";
-    maintainers = with maintainers; [ jcumming aszlig ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d096ceb7042f..bfa636fe7f01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9837,8 +9837,6 @@ let
 
   unvanquished = callPackage ../games/unvanquished { };
 
-  uqm = callPackage ../games/uqm { };
-
   urbanterror = callPackage ../games/urbanterror { };
 
   ut2004demo = callPackage ../games/ut2004demo { };
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 8eb08d259834..13b5a43b3403 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -1681,7 +1681,6 @@ let
   unetbootin = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   unison = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   upower = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  uqm = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   urbanterror = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   usbmuxd = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   uzbl = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
