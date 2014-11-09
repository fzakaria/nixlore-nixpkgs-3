From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: removed old beta.
Date: Sun, 09 Nov 2014 19:59:50 +0000
Message-ID: <4915.patch.bc1166c0216a@nixpkgs.nixlore.dev>
In-Reply-To: <4915@nixpkgs.nixlore.dev>
References: <4915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4915/commits/bc1166c0216a7ca30dc1fbea086ec87d5f63827d
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncmpcpp/beta.nix | 30 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/applications/audio/ncmpcpp/beta.nix

diff --git a/pkgs/applications/audio/ncmpcpp/beta.nix b/pkgs/applications/audio/ncmpcpp/beta.nix
deleted file mode 100644
index 7398d2ded82f..000000000000
--- a/pkgs/applications/audio/ncmpcpp/beta.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, ncurses, curl, taglib, fftw, mpd_clientlib, pkgconfig
-, boost, readline, libiconvOrEmpty }:
-
-stdenv.mkDerivation rec {
-  version = "0.6_beta5";
-  name = "ncmpcpp-${version}";
-
-  src = fetchurl {
-    url = "http://ncmpcpp.rybczak.net/stable/ncmpcpp-${version}.tar.bz2";
-    sha256 = "05h4mahnh39y9ab333whsgspj5mnbdkqfssgfi4r0zf1fvjwlwj6";
-  };
-
-  buildInputs = [ ncurses curl taglib fftw mpd_clientlib pkgconfig boost readline ]
-    ++ libiconvOrEmpty;
-
-  configureFlags = [
-    "BOOST_LIB_SUFFIX="
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Curses-based interface for MPD (music player daemon)";
-    homepage    = http://unkart.ovh.org/ncmpcpp/;
-    license     = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fpletz ];
-    platforms   = platforms.all;
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5631fa6219c9..3d93e3f83462 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10153,8 +10153,6 @@ let
 
   ncmpcpp = callPackage ../applications/audio/ncmpcpp { };
 
-  ncmpcppBeta = callPackage ../applications/audio/ncmpcpp/beta.nix { };
-
   normalize = callPackage ../applications/audio/normalize { };
 
   mplayer = callPackage ../applications/video/mplayer {
