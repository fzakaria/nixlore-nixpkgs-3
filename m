From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pulseaudio-module-sndio: init at 12.0
Date: Mon, 15 Apr 2019 23:59:10 +0000
Message-ID: <59652.patch.0157954e9b30@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652/commits/0157954e9b30dbcb57114e0e5946edb0c08eaf7e
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pulseaudio-module-sndio/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/audio/pulseaudio-module-sndio/default.nix

diff --git a/pkgs/applications/audio/pulseaudio-module-sndio/default.nix b/pkgs/applications/audio/pulseaudio-module-sndio/default.nix
new file mode 100644
index 000000000000..93306be8a179
--- /dev/null
+++ b/pkgs/applications/audio/pulseaudio-module-sndio/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, runCommand, fetchFromGitHub, pkgconfig, libsndio, pulseaudio, libtool }:
+
+let
+  pulsecore = runCommand "pulseaudio-sources" {} ''
+    tar -xf ${pulseaudio.src}
+    mv pulseaudio*/src/pulsecore $out
+  '';
+in stdenv.mkDerivation rec {
+  pname = "pulseaudio-module-sndio";
+  version = "12.0";
+
+  src = fetchFromGitHub {
+    owner = "t6";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256:1xngzqhg01df9fgadv10nmjxpzsykycbxrs241ilpr98x1vf1kn5";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libsndio pulseaudio libtool ];
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PULSE_MODDIR=/lib/pulse-${pulseaudio.version}/modules"
+  ];
+
+  postPatch = ''
+    # upstream has a copy of pulsecore in its repo
+    rm -r pulsecore
+    ln -s ${pulsecore} pulsecore
+
+    substituteInPlace Makefile --replace '${"\${PULSE_VERSION}"}' ${pulseaudio.version}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A module for PulseAudio to support playing to sndio servers.";
+    homepage    = https://github.com/t6/pulseaudio-module-sndio;
+    maintainers = with maintainers; [ ajs124 ];
+    license     = with licenses; [ isc lgpl21Plus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42f1920055fd..7efd695c156f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14696,6 +14696,8 @@ in
     pulseaudio = pulseaudioFull;
   };
 
+  pulseaudio-module-sndio = callPackage ../applications/audio/pulseaudio-module-sndio { };
+
   bluez = bluez5;
 
   bluezFull = bluez.override {
