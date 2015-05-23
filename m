From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Inital commit for Darkice
Date: Sat, 23 May 2015 21:33:06 +0000
Message-ID: <7959.patch.aa1ce4628100@nixpkgs.nixlore.dev>
In-Reply-To: <7959@nixpkgs.nixlore.dev>
References: <7959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7959/commits/aa1ce46281005c7f08f7f2a286a3606298d0d27a
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                  |  1 +
 pkgs/tools/audio/darkice/default.nix | 33 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/audio/darkice/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index bf1e1bba1c8f..5f7dc6f77967 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -98,6 +98,7 @@
   iand675 = "Ian Duncan <ian@iankduncan.com>";
   ianwookim = "Ian-Woo Kim <ianwookim@gmail.com>";
   iElectric = "Domen Kozar <domen@dev.si>";
+  ikervagyok = "Balázs Lengyel <ikervagyok@gmail.com>";
   iyzsong = "Song Wenwu <iyzsong@gmail.com>";
   j-keck = "Jürgen Keck <jhyphenkeck@gmail.com>";
   jagajaga = "Arseniy Seroka <ars.seroka@gmail.com>";
diff --git a/pkgs/tools/audio/darkice/default.nix b/pkgs/tools/audio/darkice/default.nix
new file mode 100644
index 000000000000..8a9393cd1f63
--- /dev/null
+++ b/pkgs/tools/audio/darkice/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, alsaLib, faac, jack2, lame, libopus, libpulseaudio, libsamplerate, libvorbis }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "darkice-${version}";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/darkice/${version}/darkice-${version}.tar.gz";
+    sha256 = "0m5jzmja7a9x15zl1634bhxrg3rccph9rkar0rmz6wlw5nzakyxk";
+  };
+
+  configureFlags = [
+    "--with-alsa-prefix=${alsaLib}"
+    "--with-faac-prefix=${faac}"
+    "--with-jack-prefix=${jack2}"
+    "--with-lame-prefix=${lame}"
+    "--with-opus-prefix=${libopus}"
+    "--with-pulseaudio-prefix=${libpulseaudio}"
+    "--with-samplerate-prefix=${libsamplerate}"	
+    "--with-vorbis-prefix=${libvorbis}"
+#    "--with-aacplus-prefix=${aacplus}" ### missing: aacplus
+#    "--with-twolame-prefix=${twolame}" ### missing: twolame
+  ];
+
+  meta = {
+    homepage = http://darkice.org/;
+    description = "Live audio streamer";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ ikervagyok ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b43fb9c78961..0a9d729f2e47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1759,6 +1759,8 @@ let
 
   icecast = callPackage ../servers/icecast { };
 
+  darkice = callPackage ../tools/audio/darkice { };
+
   icoutils = callPackage ../tools/graphics/icoutils { };
 
   idutils = callPackage ../tools/misc/idutils { };
