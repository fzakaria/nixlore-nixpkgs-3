From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sayonara player: init at 0.9.3
Date: Thu, 13 Oct 2016 11:10:16 +0000
Message-ID: <19509.patch.a2c8ac8a16b6@nixpkgs.nixlore.dev>
In-Reply-To: <19509@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509/commits/a2c8ac8a16b6fc5620371403efeec7a770055f8e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sayonara/default.nix | 59 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/audio/sayonara/default.nix

diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
new file mode 100644
index 000000000000..6ce74dc4086f
--- /dev/null
+++ b/pkgs/applications/audio/sayonara/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchurl
+, pkgconfig, cmake
+, pulseaudio
+, libmtp, taglib, zlib
+, pcre
+, qtbase, qttools
+, gstreamer, gst-plugins-base, gst-plugins-bad, gst-plugins-ugly
+, wrapGAppsHook }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec{
+
+  name = "sayonara-player-${version}";
+  version = "0.9.3-git2-20170509";
+
+  src = fetchurl {
+    url = "https://sayonara-player.com/sw/${name}.tar.gz";
+    sha256 = "1x8lbh7v9nppbaizqv03vgnnmpx916q0ifna6ym874ixgv7wc4h4";
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake wrapGAppsHook ];
+
+  buildInputs = [ qtbase qttools
+    pcre libmtp
+    taglib zlib gstreamer gst-plugins-base gst-plugins-bad gst-plugins-ugly ];
+
+   preConfigure = ''
+     export NIX_CFLAGS_COMPILE="-I${gst-plugins-base.dev}/include/gstreamer-1.0 $NIX_CFLAGS_COMPILE"
+   '';
+
+   # TODO: alert upstream developers about it
+   preBuild = ''
+     sed -i -e 's|/var/empty/share|$out/share|' src/GUI/Resources/Icons/cmake_install.cmake
+   '';
+
+   meta = with stdenv.lib;{
+    homapege = "https://sayonara-player.com/";
+    description = "A lightweight audio player, written in C++ and using Qt5 and Gstreamer";
+    longDescription = ''
+       Sayonara is a small, clear and fast audio player for Linux written in
+       C++, supported by the Qt framework. It uses Gstreamer as audio backend.
+
+       Although Sayonara is considered as a lightweight player, it holds a lot
+       of features to organize even big music collections.
+
+       Most of them are known from the bigger and well known audio players. But
+       in contrast to most of the other players the main focus during developing
+       has been performance, low CPU usage and low memory consumption.
+
+       So Sayonara is a good alternative to players like Rhythmbox, Clementine
+       or Amarok. Those who miss Winamp for Linux should give Sayonara a try.
+       One of Sayonara's goals is intuitive and easy usablility. Currently it 
+       is only available for Linux.
+    '';
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffca1ff4fb15..63f08f445d1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15963,6 +15963,11 @@ with pkgs;
     vte = gnome3.vte;
   };
 
+  sayonara  = libsForQt5.callPackage ../applications/audio/sayonara {
+    inherit (gst_all_1) gst-plugins-base gst-plugins-bad gst-plugins-ugly;
+    pulseaudio = libpulseaudio;
+  };
+
   sbagen = callPackage ../applications/misc/sbagen { };
 
   scantailor = callPackage ../applications/graphics/scantailor {
