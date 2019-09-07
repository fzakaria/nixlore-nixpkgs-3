From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shuriken: init at 0.5.2
Date: Sat, 07 Sep 2019 07:40:14 +0000
Message-ID: <68246.patch.a02a326464c4@nixpkgs.nixlore.dev>
In-Reply-To: <68246@nixpkgs.nixlore.dev>
References: <68246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68246/commits/a02a326464c47df7538fa073b83ec08b1c700e34
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/shuriken/default.nix | 33 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/audio/shuriken/default.nix

diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
new file mode 100644
index 000000000000..44b40362dec2
--- /dev/null
+++ b/pkgs/applications/audio/shuriken/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, qmake, alsaLib, jack2, rubberband, aubio, libsndfile
+, liblo, libsamplerate }:
+
+stdenv.mkDerivation rec {
+  name = "shuriken-${version}";
+  version = "0.5.2";
+  src = fetchFromGitHub {
+    owner = "rock-hopper";
+    repo = "shuriken";
+    rev = "v${version}";
+    sha256 = "1mvrh6zp0fwii96kv3qfga5kvy7imxkccq51iy6qnbf7bxfkb52s";
+  };
+
+  nativeBuildInputs = [ qmake ];
+  qmakeFlags = [ "./Shuriken.pro" ];
+  buildInputs = [ alsaLib jack2 rubberband aubio libsndfile liblo libsamplerate ];
+
+  preBuild = ''
+    mkdir -p lib
+    pushd src/SndLibShuriken
+    ./configure --without-audio --without-s7
+    make -w
+    mv -v libsndlib_shuriken.a ../../lib/
+    popd
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Shuriken beat slicer";
+    homepage = https://github.com/rock-hopper/shuriken;
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 120ffd7504bb..202ae0c3c880 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19627,6 +19627,8 @@ in
 
   shogun = callPackage ../applications/science/machine-learning/shogun { };
 
+  shuriken = callPackage ../applications/audio/shuriken { inherit (qt5) qmake; };
+
   sky = callPackage ../applications/networking/instant-messengers/sky {};
 
   smplayer = libsForQt5.callPackage ../applications/video/smplayer { };
