From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rtmidi: 2.1.1 -> 3.0.0 (as rtmidi3)
Date: Thu, 28 Dec 2017 11:50:45 +0000
Message-ID: <33132.patch.5db4ef45637c@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132/commits/5db4ef45637c8bfa6d0efde69406fdfad8891585
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/audio/rtmidi/default.nix        | 29 -------------------
 .../libraries/audio/rtmidi/rtmidi2.nix        | 29 +++++++++++++++++++
 .../libraries/audio/rtmidi/rtmidi3.nix        | 14 +++++++++
 pkgs/top-level/all-packages.nix               |  6 +++-
 4 files changed, 48 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/libraries/audio/rtmidi/default.nix
 create mode 100644 pkgs/development/libraries/audio/rtmidi/rtmidi2.nix
 create mode 100644 pkgs/development/libraries/audio/rtmidi/rtmidi3.nix

diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
deleted file mode 100644
index 022c55045967..000000000000
--- a/pkgs/development/libraries/audio/rtmidi/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, libtool, libjack2, alsaLib, pkgconfig }:
-
-stdenv.mkDerivation rec {
-  version = "2.1.1";
-  name = "rtmidi-${version}";
-
-  src = fetchFromGitHub {
-    owner = "thestk";
-    repo = "rtmidi";
-    rev = "${version}";
-    sha256 = "11pl45lp8sq5xkpipwk622w508nw0qcxr03ibicqn1lsws0hva96";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ autoconf automake libtool libjack2 alsaLib ];
-
-  preConfigure = ''
-    ./autogen.sh --no-configure
-    ./configure
-  '';
-
-  meta = {
-    description = "A set of C++ classes that provide a cross platform API for realtime MIDI input/output";
-    homepage =  http://www.music.mcgill.ca/~gary/rtmidi/;
-    license = stdenv.lib.licenses.mit;
-    maintainers = [ stdenv.lib.maintainers.magnetophon ];
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/development/libraries/audio/rtmidi/rtmidi2.nix b/pkgs/development/libraries/audio/rtmidi/rtmidi2.nix
new file mode 100644
index 000000000000..022c55045967
--- /dev/null
+++ b/pkgs/development/libraries/audio/rtmidi/rtmidi2.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, autoconf, automake, libtool, libjack2, alsaLib, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  version = "2.1.1";
+  name = "rtmidi-${version}";
+
+  src = fetchFromGitHub {
+    owner = "thestk";
+    repo = "rtmidi";
+    rev = "${version}";
+    sha256 = "11pl45lp8sq5xkpipwk622w508nw0qcxr03ibicqn1lsws0hva96";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ autoconf automake libtool libjack2 alsaLib ];
+
+  preConfigure = ''
+    ./autogen.sh --no-configure
+    ./configure
+  '';
+
+  meta = {
+    description = "A set of C++ classes that provide a cross platform API for realtime MIDI input/output";
+    homepage =  http://www.music.mcgill.ca/~gary/rtmidi/;
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.magnetophon ];
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/libraries/audio/rtmidi/rtmidi3.nix b/pkgs/development/libraries/audio/rtmidi/rtmidi3.nix
new file mode 100644
index 000000000000..5b75118aa2d0
--- /dev/null
+++ b/pkgs/development/libraries/audio/rtmidi/rtmidi3.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchFromGitHub, rtmidi2 }:
+
+rtmidi2.overrideAttrs (oldAttrs: rec {
+  name    = "rtmidi-${version}";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner  = "thestk";
+    repo   = "rtmidi";
+    rev    = "v${version}";
+    sha256 = "1z4sj85vvnmvg4pjjs963ghi69srb63jp5xpck46dcb9wgypdviy";
+  };
+
+})
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dffab832a9d9..395b0306a622 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4283,7 +4283,11 @@ with pkgs;
 
   rtaudio = callPackage ../development/libraries/audio/rtaudio { };
 
-  rtmidi = callPackage ../development/libraries/audio/rtmidi { };
+  rtmidi2 = callPackage ../development/libraries/audio/rtmidi/rtmidi2.nix { };
+  rtmidi3 = callPackage ../development/libraries/audio/rtmidi/rtmidi3.nix {
+    inherit (self) rtmidi2;
+  };
+  rtmidi = rtmidi2;
 
   openmpi = callPackage ../development/libraries/openmpi { };
 
