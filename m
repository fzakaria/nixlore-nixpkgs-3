From: "Wesley Nelson" <wesley@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] colobot: init at 0.1.12-alpha
Date: Fri, 17 Apr 2020 03:27:24 +0000
Message-ID: <85419.patch.854920d7878c@nixpkgs.nixlore.dev>
In-Reply-To: <85419@nixpkgs.nixlore.dev>
References: <85419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85419/commits/854920d7878c5dea2319bb3673690ce30291b5cd
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

colobot: remove vorbisTools argument

colobot: reduce scope of `colobotMusic`

colobot: use cmake flag instead of using sed

colobot: clean up regex
---
 pkgs/games/colobot/default.nix  | 94 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/games/colobot/default.nix

diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
new file mode 100644
index 000000000000..9b1de2d28e16
--- /dev/null
+++ b/pkgs/games/colobot/default.nix
@@ -0,0 +1,94 @@
+{ SDL2
+, SDL2_image
+, SDL2_ttf
+, boost
+, cmake
+, doxygen
+, fetchFromGitHub
+, fetchurl
+, gettext
+, glew
+, libogg
+, libpng
+, librsvg
+, libsndfile
+, libvorbis
+, openal
+, perl
+, physfs
+, python27
+, stdenv
+, xmlstarlet
+}:
+
+stdenv.mkDerivation rec {
+  pname = "colobot";
+  version = "0.1.12-alpha";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "colobot-gold-${version}";
+    sha256 = "1c181cclkrnspgs07lvndg2c81cjq3smkv7qim8c470cj88rcrp2";
+    fetchSubmodules = true; # For data/ subdirectory.
+  };
+
+  # NOTE: There is a warning about missing po4a, but including it in the
+  # build inputs causes compilation to fail. See nixpkgs issue #61035.
+  # Thankfully, we can just exclude that package and it compiles fine.
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    gettext
+    librsvg
+    perl
+    python27
+    xmlstarlet
+  ];
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_ttf
+    boost
+    glew
+    libogg
+    libpng
+    libsndfile
+    libvorbis
+    openal
+    physfs
+  ];
+
+  cmakeFlags = [ "-DCOLOBOT_INSTALL_BIN_DIR=${placeholder "out"}/bin" ];
+
+  postPatch = let
+    colobotMusic = fetchurl {
+      url =
+        "https://colobot.info/files/music/colobot-music_ogg_${version}.tar.gz";
+      sha256 = "1s86cd36rwkff329mb1ay1wi5qqyi35564ppgr3f4qqz9wj9vs2m";
+    };
+  in ''
+   # The installation process attempts to use wget to download music files
+   # from https://colobot.info. To get around this, we remove the wget check
+   # and instead populate the music directory ourselves:
+
+   sed -i 's/find_program(WGET wget)//' \
+            data/music/CMakeLists.txt
+   tar -xvf ${colobotMusic} -Cdata/music
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Educational programming strategy game";
+    longDescription = ''
+      Colobot: Gold Edition is a real-time strategy game, where you can program
+      your units (bots) in a language called CBOT, which is similar to C++ and
+      Java.  Your mission is to find a new planet to live and survive. You can
+      save humanity and get programming skills!
+    '';
+    homepage = "https://colobot.info/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ wesnel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0771c887105c..4119a5dc54ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -167,6 +167,8 @@ in
 
   colorz = callPackage ../tools/misc/colorz { };
 
+  colobot = callPackage ../games/colobot {  };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit dhall-nix;
   };
