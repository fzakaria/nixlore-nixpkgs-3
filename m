From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] flwrap: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:13 +0000
Message-ID: <55483.patch.0dbf08ab6479@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/0dbf08ab64797c89f2880db7082db82b70921e65
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flwrap/default.nix  | 34 ----------------------
 pkgs/applications/radio/flwrap/default.nix | 34 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 35 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/misc/flwrap/default.nix
 create mode 100644 pkgs/applications/radio/flwrap/default.nix

diff --git a/pkgs/applications/misc/flwrap/default.nix b/pkgs/applications/misc/flwrap/default.nix
deleted file mode 100644
index b96f3c2b3278..000000000000
--- a/pkgs/applications/misc/flwrap/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv
-, fetchurl
-, fltk13
-, libjpeg
-, pkgconfig
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.3.5";
-  pname = "flwrap";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fldigi/${name}.tar.gz";
-    sha256 = "0qqivqkkravcg7j45740xfky2q3k7czqpkj6y364qff424q2pppg";
-  };
-
-  buildInputs = [
-    fltk13
-    libjpeg
-  ];
-
-  nativeBuildInputs = [
-    pkgconfig
-  ];
-
-  meta = {
-    description = "Digital modem file transfer program";
-    homepage = https://sourceforge.net/projects/fldigi/;
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ dysinger ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/flwrap/default.nix b/pkgs/applications/radio/flwrap/default.nix
new file mode 100644
index 000000000000..b96f3c2b3278
--- /dev/null
+++ b/pkgs/applications/radio/flwrap/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchurl
+, fltk13
+, libjpeg
+, pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.3.5";
+  pname = "flwrap";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/fldigi/${name}.tar.gz";
+    sha256 = "0qqivqkkravcg7j45740xfky2q3k7czqpkj6y364qff424q2pppg";
+  };
+
+  buildInputs = [
+    fltk13
+    libjpeg
+  ];
+
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  meta = {
+    description = "Digital modem file transfer program";
+    homepage = https://sourceforge.net/projects/fldigi/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = with stdenv.lib.maintainers; [ dysinger ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b041bac9725..4723527ddaf8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17026,7 +17026,7 @@ in
 
   flrig = callPackage ../applications/radio/flrig { };
 
-  flwrap = callPackage ../applications/misc/flwrap { };
+  flwrap = callPackage ../applications/radio/flwrap { };
 
   fluidsynth = callPackage ../applications/audio/fluidsynth {
      inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio CoreMIDI CoreServices;
