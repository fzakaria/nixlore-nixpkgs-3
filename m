From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Aegisub: New Package
Date: Sun, 22 Dec 2013 21:07:38 +0000
Message-ID: <1400.patch.c3e8594631a6@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400/commits/c3e8594631a6c594c17e5f0cb2e86b51fad5683e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding Aegisub: an advanced movie subtitle editor
---
 pkgs/applications/video/aegisub/default.nix | 54 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/video/aegisub/default.nix

diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
new file mode 100644
index 000000000000..fe661b9c7252
--- /dev/null
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -0,0 +1,54 @@
+{stdenv, fetchurl
+, libX11, gettext, wxGTK29
+, libiconv, fontconfig, freetype
+, mesa
+, libass, fftw, ffms
+, ffmpeg, pkgconfig, zlib # Undocumented (?) dependencies
+, spellChecking ? true, hunspell ? null
+, automationSupport ? true, lua5_1 ? null 
+, openalSupport ? false, openal ? null
+, alsaSupport ? true, alsaLib ? null
+}:
+
+assert spellChecking -> (hunspell != null);
+assert automationSupport -> (lua5_1 != null);
+assert openalSupport -> (openal != null);
+assert alsaSupport -> (alsaLib != null);
+
+
+stdenv.mkDerivation rec {
+  
+  name = "aegisub-${version}";
+  version = "3.0.4";
+
+  src = fetchurl {
+    url = "http://ftp.aegisub.org/pub/releases/${name}.tar.xz";
+    md5 = "0f22d63ed4c502f3801795fa623a4f41";
+  };
+
+  buildInputs = with stdenv.lib;
+  [ libX11 gettext wxGTK29 libiconv fontconfig freetype mesa libass fftw ffms ffmpeg pkgconfig zlib ]
+  ++ optional spellChecking hunspell
+  ++ optional automationSupport lua5_1
+  ++ optional openalSupport openal
+  ++ optional alsaSupport alsaLib
+  ;
+
+  NIX_LDFLAGS = "-liconv -lavutil -lavformat -lavcodec -lswscale -lz -lm";
+  
+  preConfigure = "cd aegisub"; 
+  
+  meta = {
+    description = "An advanced subtitle editor";
+    longDescription = ''
+    Aegisub is a free, cross-platform open source tool for creating and modifying subtitles. Aegisub makes it quick and easy to time subtitles to audio, and features many powerful tools for styling them, including a built-in real-time video preview.
+    '';
+    homepage = http://www.aegisub.org/;
+    license = "BSD"; # The sources are BSD/ISC, but they are linked against GPL'd softwares
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
+
+# TODO: parametrize lua version
+# TODO: parametrize wxGTK version
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 900d4f40797c..491d08e51ee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -399,6 +399,8 @@ let
 
   aefs = callPackage ../tools/filesystems/aefs { };
 
+  aegisub = callPackage ../applications/video/aegisub { };
+
   aespipe = callPackage ../tools/security/aespipe { };
 
   aescrypt = callPackage ../tools/misc/aescrypt { };
