From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] frogatto: init at 0.0.2018-12-09
Date: Thu, 27 Dec 2018 20:45:19 +0000
Message-ID: <52989.patch.8c7a3c71a0f9@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/8c7a3c71a0f91c1474a5f43f9c1dc6cddcd147af
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  5 ++++
 pkgs/games/frogatto/data.nix    | 21 ++++++++++++++
 pkgs/games/frogatto/default.nix | 41 ++++++++++++++++++++++++++
 pkgs/games/frogatto/engine.nix  | 51 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 5 files changed, 120 insertions(+)
 create mode 100644 pkgs/games/frogatto/data.nix
 create mode 100644 pkgs/games/frogatto/default.nix
 create mode 100644 pkgs/games/frogatto/engine.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e7750bfc47f5..71422e4ed5a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -391,6 +391,11 @@
     github = "asppsa";
     name = "Alastair Pharo";
   };
+  astro = {
+    email = "astro@spaceboyz.net";
+    github = "astro";
+    name = "Astro";
+  };
   astsmtl = {
     email = "astsmtl@yandex.ru";
     github = "astsmtl";
diff --git a/pkgs/games/frogatto/data.nix b/pkgs/games/frogatto/data.nix
new file mode 100644
index 000000000000..dc63b650d9cf
--- /dev/null
+++ b/pkgs/games/frogatto/data.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub,
+}:
+
+let
+  version = "0.0.2018-12-09";
+  source = fetchFromGitHub {
+    owner = "frogatto";
+    repo = "frogatto";
+    # master branch as of 2018-12-18
+    rev = "8f261b5d3fca3c88e6a534316a28378cf687d3e5";
+    sha256 = "0nyfwfyy5gxp61ydna299nq9p5wra9mk0bf1drdngg6bwws1hrqx";
+  };
+in stdenv.mkDerivation {
+  name = "frogatto-data-${version}";
+  src = source;
+
+  installPhase = ''
+    mkdir -p $out/share/frogatto/modules
+    cp -ar . $out/share/frogatto/modules/frogatto
+  '';
+}
diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
new file mode 100644
index 000000000000..f76d57234235
--- /dev/null
+++ b/pkgs/games/frogatto/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildEnv, stdenv, callPackage, makeWrapper, makeDesktopItem,
+}:
+
+let
+  description = "Action-adventure game, starring a certain quixotic frog";
+  engine = callPackage ./engine.nix { };
+  data = callPackage ./data.nix { };
+  desktopItem = makeDesktopItem {
+    name = "frogatto";
+    exec = "frogatto";
+    startupNotify = "true";
+    icon = "${data}/share/frogatto/modules/frogatto/images/os/frogatto-icon.png";
+    comment = description;
+    desktopName = "Frogatto";
+    genericName = "frogatto";
+    categories = "Application;Game;ArcadeGame;";
+  };
+  version = "0.0.2018-12-09";
+in buildEnv rec {
+  name = "frogatto-${version}";
+
+  buildInputs = [ makeWrapper ];
+  paths = [ engine data desktopItem ];
+  pathsToLink = [ "/bin" "/share/frogatto/data" "/share/frogatto/images" "/share/frogatto/modules" ];
+
+  postBuild = with stdenv.lib; let
+    engine_path = lib.getOutput "bin" engine;
+  in ''
+    wrapProgram $out/bin/frogatto \
+      --run "cd $out/share/frogatto"
+    cp -r ${desktopItem}/share/applications $out/share/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://frogatto.com;
+    description = description;
+    license = [ licenses.cc-by-30 licenses.unfree ];
+    platforms = platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ astro ];
+  };
+}
diff --git a/pkgs/games/frogatto/engine.nix b/pkgs/games/frogatto/engine.nix
new file mode 100644
index 000000000000..f30ed82439f9
--- /dev/null
+++ b/pkgs/games/frogatto/engine.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitHub, bash, which,
+  boost, SDL2, SDL2_image, SDL2_mixer, SDL2_ttf,
+  glew, zlib, icu, pkgconfig, cairo, libvpx,
+}:
+
+let
+  version = "0.0.2018-11-28";
+  source = fetchFromGitHub {
+    owner = "anura-engine";
+    repo = "anura";
+    fetchSubmodules = true;
+    # trunk branch as of 2018-11-28
+    rev = "8070111467802dc772c0a6c7806ecd16b0bcdaa9";
+    sha256 = "0xbqwfmws69n7iiz17n93h4jiw39cwyf7hxw0qi2c8cccr37b1nr";
+  };
+in stdenv.mkDerivation {
+  name = "anura-${version}";
+
+  src = source;
+
+  buildInputs = [
+    bash
+    which
+    boost
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    glew
+    zlib
+    icu
+    pkgconfig
+    cairo
+    libvpx
+  ];
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/frogatto
+    cp -ar data images modules $out/share/frogatto/
+    cp -a anura $out/bin/frogatto
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/anura-engine/anura;
+    description = "Game engine used by Frogatto";
+    license = licenses.zlib;
+    platforms = platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ astro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c29d384a77fa..92ed9fae2497 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23298,4 +23298,6 @@ in
   newlibCross = callPackage ../development/misc/newlib {
     stdenv = crossLibcStdenv;
   };
+
+  frogatto = callPackage ../games/frogatto { };
 }
