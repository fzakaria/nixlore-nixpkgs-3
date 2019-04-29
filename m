From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osmid: init at v0.6.1
Date: Mon, 29 Apr 2019 18:04:08 +0000
Message-ID: <60432.patch.ca4a3372a075@nixpkgs.nixlore.dev>
In-Reply-To: <60432@nixpkgs.nixlore.dev>
References: <60432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60432/commits/ca4a3372a075180684554adf8773777614f77f53
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/osmid/default.nix    | 33 ++++++++++++++++++++
 pkgs/applications/audio/sonic-pi/default.nix | 24 ++------------
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 37 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/applications/audio/osmid/default.nix

diff --git a/pkgs/applications/audio/osmid/default.nix b/pkgs/applications/audio/osmid/default.nix
new file mode 100644
index 000000000000..7f038a085b45
--- /dev/null
+++ b/pkgs/applications/audio/osmid/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, alsaLib
+, libX11
+}:
+
+stdenv.mkDerivation rec {
+  name = "osmid";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "llloret";
+    repo = "osmid";
+    rev = "v${version}";
+    sha256 = "1lvdn05y5b0gfpf9y5zk84pw7phm7x0qbivixx8yy111na7p3rd5";
+  };
+
+  buildInputs = [ cmake alsaLib libX11 ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp {m2o,o2m} $out/bin/
+  '';
+
+  meta = {
+    homepage = https://github.com/llloret/osmid;
+    description = "A lightweight, portable, easy to use tool to convert MIDI to OSC and OSC to MIDI";
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ c0deaddict ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index f360839cbda6..c9627acfb1db 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -12,35 +12,15 @@
 , bash
 , makeWrapper
 , jack2Full
-, alsaLib
-, libX11
+, osmid
 }:
 
 let
+
   supercollider = libsForQt5.callPackage ../../../development/interpreters/supercollider {
     fftw = fftwSinglePrec;
   };
 
-  # sonic-pi uses a specific version of osmid:
-  # https://github.com/samaaron/sonic-pi/blob/0fff19db99350ab143a3a5c3e353c73555ca3574/app/gui/qt/build-debian-app#L12
-  osmid = stdenv.mkDerivation rec {
-    name = "osmid";
-
-    src = fetchFromGitHub {
-      owner = "llloret";
-      repo = "osmid";
-      rev = "391f35f789f18126003d2edf32902eb714726802";
-      sha256 = "sha256:0v5pm5fpz7ckrvz7w2r74nkkvyhjdhl7k12p6vj5n67xf9wvq3ib";
-    };
-
-    buildInputs = [ cmake alsaLib libX11 ];
-
-    installPhase = ''
-      mkdir -p $out/bin
-      cp {m2o,o2m} $out/bin/
-    '';
-  };
-
 in stdenv.mkDerivation rec {
   version = "3.1.0";
   name = "sonic-pi-${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df4181c4325d..386d002675d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12300,6 +12300,8 @@ in
 
   osm-gps-map = callPackage ../development/libraries/osm-gps-map { };
 
+  osmid = callPackage ../applications/audio/osmid { };
+
   osinfo-db = callPackage ../data/misc/osinfo-db { };
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
