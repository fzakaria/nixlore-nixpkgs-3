From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] qradiolink: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:19 +0000
Message-ID: <55483.patch.bb001f066d70@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/bb001f066d7003d1b2716280f9eaf5e4add96a0d
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qradiolink/default.nix | 59 -------------------
 .../applications/radio/qradiolink/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 60 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/misc/qradiolink/default.nix
 create mode 100644 pkgs/applications/radio/qradiolink/default.nix

diff --git a/pkgs/applications/misc/qradiolink/default.nix b/pkgs/applications/misc/qradiolink/default.nix
deleted file mode 100644
index 63906d996ba6..000000000000
--- a/pkgs/applications/misc/qradiolink/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ stdenv, fetchFromGitHub, alsaLib, boost
-, qt4, libpulseaudio, codec2, libconfig
-, gnuradio, gnuradio-osmosdr, gsm
-, libopus, libjpeg, protobuf, qwt, speex
-} :
-
-let
-  version = "0.5.0";
-
-in stdenv.mkDerivation {
-  name = "qradiolink-${version}";
-
-  src = fetchFromGitHub {
-    owner = "kantooon";
-    repo = "qradiolink";
-    rev = "${version}";
-    sha256 = "0xhg5zhjznmls5m3rhpk1qx0dipxmca12s85w15d0i7qwva2f1gi";
-  };
-
-  preBuild = ''
-    cd ext
-    protoc --cpp_out=. Mumble.proto
-    protoc --cpp_out=. QRadioLink.proto
-    cd ..
-    qmake
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp qradiolink $out/bin
-  '';
-
-  buildInputs = [
-    qt4
-    alsaLib
-    boost
-    libpulseaudio
-    codec2
-    libconfig
-    gsm
-    gnuradio
-    gnuradio-osmosdr
-    libopus
-    libjpeg
-    protobuf
-    speex
-    qwt
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "SDR transceiver application for analog and digital modes";
-    homepage = http://qradiolink.org/;
-    license = licenses.agpl3;
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
new file mode 100644
index 000000000000..63906d996ba6
--- /dev/null
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchFromGitHub, alsaLib, boost
+, qt4, libpulseaudio, codec2, libconfig
+, gnuradio, gnuradio-osmosdr, gsm
+, libopus, libjpeg, protobuf, qwt, speex
+} :
+
+let
+  version = "0.5.0";
+
+in stdenv.mkDerivation {
+  name = "qradiolink-${version}";
+
+  src = fetchFromGitHub {
+    owner = "kantooon";
+    repo = "qradiolink";
+    rev = "${version}";
+    sha256 = "0xhg5zhjznmls5m3rhpk1qx0dipxmca12s85w15d0i7qwva2f1gi";
+  };
+
+  preBuild = ''
+    cd ext
+    protoc --cpp_out=. Mumble.proto
+    protoc --cpp_out=. QRadioLink.proto
+    cd ..
+    qmake
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp qradiolink $out/bin
+  '';
+
+  buildInputs = [
+    qt4
+    alsaLib
+    boost
+    libpulseaudio
+    codec2
+    libconfig
+    gsm
+    gnuradio
+    gnuradio-osmosdr
+    libopus
+    libjpeg
+    protobuf
+    speex
+    qwt
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "SDR transceiver application for analog and digital modes";
+    homepage = http://qradiolink.org/;
+    license = licenses.agpl3;
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f8e009406ab..0e2ab4c5262b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12395,7 +12395,7 @@ in
 
   lvtk = callPackage ../development/libraries/audio/lvtk { };
 
-  qradiolink = callPackage ../applications/misc/qradiolink { };
+  qradiolink = callPackage ../applications/radio/qradiolink { };
 
   qrupdate = callPackage ../development/libraries/qrupdate { };
 
