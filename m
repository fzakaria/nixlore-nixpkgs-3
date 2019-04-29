From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sonic-pi: add midi in/out support
Date: Mon, 29 Apr 2019 18:04:07 +0000
Message-ID: <60432.patch.17a643e7bdf5@nixpkgs.nixlore.dev>
In-Reply-To: <60432@nixpkgs.nixlore.dev>
References: <60432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60432/commits/17a643e7bdf5822fce3d041db356713be9e7a951
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-pi/default.nix | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index ee72b6cdb1a4..f360839cbda6 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -12,6 +12,8 @@
 , bash
 , makeWrapper
 , jack2Full
+, alsaLib
+, libX11
 }:
 
 let
@@ -19,6 +21,26 @@ let
     fftw = fftwSinglePrec;
   };
 
+  # sonic-pi uses a specific version of osmid:
+  # https://github.com/samaaron/sonic-pi/blob/0fff19db99350ab143a3a5c3e353c73555ca3574/app/gui/qt/build-debian-app#L12
+  osmid = stdenv.mkDerivation rec {
+    name = "osmid";
+
+    src = fetchFromGitHub {
+      owner = "llloret";
+      repo = "osmid";
+      rev = "391f35f789f18126003d2edf32902eb714726802";
+      sha256 = "sha256:0v5pm5fpz7ckrvz7w2r74nkkvyhjdhl7k12p6vj5n67xf9wvq3ib";
+    };
+
+    buildInputs = [ cmake alsaLib libX11 ];
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp {m2o,o2m} $out/bin/
+    '';
+  };
+
 in stdenv.mkDerivation rec {
   version = "3.1.0";
   name = "sonic-pi-${version}";
@@ -57,6 +79,10 @@ in stdenv.mkDerivation rec {
   buildPhase = ''
     export SONIC_PI_HOME=$TMPDIR
     export AUBIO_LIB=${aubio}/lib/libaubio.so
+    export OSMID_DIR=app/server/native/osmid
+
+    mkdir -p $OSMID_DIR
+    cp ${osmid}/bin/{m2o,o2m} $OSMID_DIR
 
     pushd app/server/ruby/bin
       ./compile-extensions.rb
