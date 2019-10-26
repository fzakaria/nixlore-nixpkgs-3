From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keeperrl: init at 2019-10-21
Date: Sat, 26 Oct 2019 21:24:47 +0000
Message-ID: <72051.patch.76d40ffb80fb@nixpkgs.nixlore.dev>
In-Reply-To: <72051@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051/commits/76d40ffb80fb797715ef804e5934fd9657d668aa
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/keeperrl/default.nix           | 57 +++++++++++++++++++++++
 pkgs/games/keeperrl/makefile_cflags.patch | 11 +++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/games/keeperrl/default.nix
 create mode 100644 pkgs/games/keeperrl/makefile_cflags.patch

diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
new file mode 100644
index 000000000000..2f5e802b913d
--- /dev/null
+++ b/pkgs/games/keeperrl/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchFromGitHub, SDL2, SDL2_image, openal, libvorbis, zlib, curl,
+  libGL, makeWrapper, boost, makeDesktopItem }:
+
+stdenv.mkDerivation rec {
+  pname = "keeperrl";
+  version = "2019-10-21";
+
+  src = fetchFromGitHub {
+    owner = "miki151";
+    repo = "keeperrl";
+    rev = "74b89ea";
+    sha256 = "17rplprichf0l52lbiampp78g8rz3msclkyja3v8kb79nxy93fns";
+  };
+
+  patches = [ ./makefile_cflags.patch ];
+
+  buildInputs = [
+    SDL2 SDL2_image openal libvorbis zlib curl libGL makeWrapper
+  ] ++ stdenv.lib.optional stdenv.isDarwin boost ;
+
+  # Needed so the builder finds SDL.h
+  CFLAGS = "-I${SDL2.dev}/include/SDL2";
+
+  makeFlags = [
+    "OPT=true"
+    "RELEASE=true"
+    "STEAMWORKS="
+    "DATA_DIR=$(out)/share/keeperrl"
+    # use ~/.local/share/KeeperRL if --user-dir not set
+    "ENABLE_LOCAL_USER_DIR=true"
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "keeperrl";
+    desktopName = "KeeperRL";
+    comment = "Ambitious dungeon builder with roguelike elements";
+    type = "Application";
+    categories = "Game";
+    exec = "keeper";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/keeperrl $out/bin $out/share/applications
+    cp ./keeper $out/bin/
+    cp -r ./appconfig.txt data_contrib data_free $out/share/keeperrl
+    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://keeperrl.com/;
+    description = "Ambitious dungeon builder with roguelike elements";
+    maintainers = with maintainers; [ rardiol ];
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/games/keeperrl/makefile_cflags.patch b/pkgs/games/keeperrl/makefile_cflags.patch
new file mode 100644
index 000000000000..100421b16293
--- /dev/null
+++ b/pkgs/games/keeperrl/makefile_cflags.patch
@@ -0,0 +1,11 @@
+--- a/Makefile
+--- b/Makefile
+@@ -4,7 +4,7 @@
+ RPATH = .
+ endif
+ 
+-CFLAGS = -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags -ftemplate-depth=512 -Wno-implicit-conversion-floating-point-to-bool -Wno-string-conversion -Wno-bool-conversion -ftemplate-backtrace-limit=0
++CFLAGS += -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags -ftemplate-depth=512 -Wno-implicit-conversion-floating-point-to-bool -Wno-string-conversion -Wno-bool-conversion -ftemplate-backtrace-limit=0
+ 
+ ifndef GCC
+ GCC = g++
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 562ffa3c743b..3670b7f20ed9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22407,6 +22407,8 @@ in
 
   ja2-stracciatella = callPackage ../games/ja2-stracciatella { };
 
+  keeperrl = callPackage ../games/keeperrl { };
+
   klavaro = callPackage ../games/klavaro {};
 
   kobodeluxe = callPackage ../games/kobodeluxe { };
