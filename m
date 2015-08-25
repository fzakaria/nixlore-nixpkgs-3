From: "Alexander" <lebedev@smartblobs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosegarden package was added
Date: Tue, 25 Aug 2015 06:36:08 +0000
Message-ID: <9436.patch.0ada33398040@nixpkgs.nixlore.dev>
In-Reply-To: <9436@nixpkgs.nixlore.dev>
References: <9436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9436/commits/0ada33398040398fc438bfedc52b127cb3c7bd2e
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../applications/audio/rosegarden/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/audio/rosegarden/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index db37043594a5..909f04e6f3fe 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -140,6 +140,7 @@
   kragniz = "Louis Taylor <kragniz@gmail.com>";
   ktosiek = "Tomasz Kontusz <tomasz.kontusz@gmail.com>";
   lassulus = "Lassulus <lassulus@gmail.com>";
+  lebastr = "Alexander Lebedev <lebastr@gmail.com>";
   leonardoce = "Leonardo Cecchi <leonardo.cecchi@gmail.com>";
   lethalman = "Luca Bruno <lucabru@src.gnome.org>";
   lhvwb = "Nathaniel Baxter <nathaniel.baxter@gmail.com>";
diff --git a/pkgs/applications/audio/rosegarden/default.nix b/pkgs/applications/audio/rosegarden/default.nix
new file mode 100644
index 000000000000..671f41e83921
--- /dev/null
+++ b/pkgs/applications/audio/rosegarden/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, qt4, pkgconfig, ladspaPlugins, ladspaH,
+  dssi, liblo, liblrdf, fftwSinglePrec, libsndfile,
+  libsamplerate, perl, makedepend, libjack2,
+  withLirc ? false, lirc ? null } :
+
+let rosegarden = rec {
+  version = "14.12";
+  base_name = "rosegarden";
+  name = "${base_name}-${version}";
+  url  = "mirror://sourceforge/rosegarden/${name}.tar.bz2";
+  sha256 = "0zhlxr1njyy6837f09l6p75js0j5mxmls6m02bqafv9j32wgnxpq";
+
+  homepage = http://www.rosegardenmusic.com/;
+  description = "Rosegarden is a music composition and editing environment.";
+  longDescription = ''
+      Rosegarden is a music composition and editing environment based around a MIDI sequencer that features a rich understanding of music notation and includes basic support for digital audio.
+      Rosegarden is an easy-to-learn, attractive application that runs on Linux, ideal for composers, musicians, music students, and small studio or home recording environments.
+      '';
+}; 
+
+in stdenv.mkDerivation {
+  inherit (rosegarden) name;
+  src = fetchurl { inherit (rosegarden) url sha256; };
+
+  QTDIR=qt4;
+  
+  buildInputs = [ qt4 pkgconfig ladspaPlugins ladspaH dssi liblo liblrdf fftwSinglePrec
+                  libsndfile libsamplerate perl makedepend libjack2 ]
+		++ stdenv.lib.optional withLirc [ lirc ];
+  
+  enableParallelBuilding = true;
+  
+  meta = with stdenv.lib; {
+    inherit (rosegarden) description longDescription version homepage;
+    maintainers = [ maintainers.lebastr ];
+    license = licenses.lgpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6363ec72668b..4fcf9eefb0ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2882,6 +2882,8 @@ let
 
   rockbox_utility = callPackage ../tools/misc/rockbox-utility { };
 
+  rosegarden = callPackage ../applications/audio/rosegarden { };
+
   rpPPPoE = builderDefsPackage (import ../tools/networking/rp-pppoe) {
     inherit ppp;
   };
