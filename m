From: "Andrew Kelley" <superjoe30@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove qgifer
Date: Tue, 06 Nov 2018 14:43:30 +0000
Message-ID: <49830.patch.10e4d63c6ca8@nixpkgs.nixlore.dev>
In-Reply-To: <49830@nixpkgs.nixlore.dev>
References: <49830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49830/commits/10e4d63c6ca85f31d7141ddbed05e5b5009ace43
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was the one who originally packaged it, but it never really worked
well. I don't think anyone is using it.
---
 pkgs/applications/video/qgifer/default.nix | 25 ----------------------
 pkgs/top-level/all-packages.nix            |  4 ----
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/applications/video/qgifer/default.nix

diff --git a/pkgs/applications/video/qgifer/default.nix b/pkgs/applications/video/qgifer/default.nix
deleted file mode 100644
index 8185e15dcc8b..000000000000
--- a/pkgs/applications/video/qgifer/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchsvn, cmake, opencv, qt4, giflib }:
-
-stdenv.mkDerivation rec {
-  name = "qgifer-${version}";
-  version = "0.2.1";
-
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/qgifer/code/tags/${name}";
-    sha256 = "0fv40n58xjwfr06ix9ga79hs527rrzfaq1sll3n2xxchpgf3wf4f";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace "SET(CMAKE_INSTALL_PREFIX" "#"
-  '';
-
-  buildInputs = [ cmake opencv qt4 giflib ];
-
-  meta = with stdenv.lib; {
-    description = "Video-based animated GIF creator";
-    homepage = https://sourceforge.net/projects/qgifer/;
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.andrewrk ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8aa4618fad2..b87b65201b0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4973,10 +4973,6 @@ with pkgs;
   esteidfirefoxplugin = callPackage ../applications/networking/browsers/mozilla-plugins/esteidfirefoxplugin { };
 
 
-  qgifer = callPackage ../applications/video/qgifer {
-    giflib = giflib_4_1;
-  };
-
   qhull = callPackage ../development/libraries/qhull { };
 
   qjoypad = callPackage ../tools/misc/qjoypad { };
