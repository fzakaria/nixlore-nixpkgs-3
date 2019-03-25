From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add recommended fixes
Date: Mon, 25 Mar 2019 01:09:48 +0000
Message-ID: <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
In-Reply-To: <58233@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233/commits/b11c79cc760b90aa009ee73e30c5731667682e81
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change license to gplv3+
- don't override buildPhase
- move build tools into nativeBuildInputs
- other minor fixes
---
 pkgs/applications/audio/giada/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
index 1432c6dea221..31a972e9e71e 100644
--- a/pkgs/applications/audio/giada/default.nix
+++ b/pkgs/applications/audio/giada/default.nix
@@ -15,7 +15,6 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   pname = "giada";
   version = "0.15.4";
 
@@ -30,20 +29,23 @@ stdenv.mkDerivation rec {
       '';
       homepage = https://www.giadamusic.com;
       platforms = platforms.linux;
-      license = lib.licenses.gpl3;
+      license = lib.licenses.gpl3Plus;
     };
 
   src = fetchFromGitHub {
     owner = "monocasual";
     repo = "giada";
-    rev = "0e9a7aa5184dc73c6d39e2e5ee6c088c46b28aa6";
+    rev = "v${version}";
     sha256 = "17ggz04gczldhy2lf0v36bgc29dyjpjbxd0f3jj7y4sv2ya5bwv9";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     autoconf
     automake
     libtool
+  ];
+
+  buildInputs = [
     fltk
     libsndfile
     libsamplerate
@@ -57,12 +59,15 @@ stdenv.mkDerivation rec {
     libpulseaudio
   ];
 
-  buildPhase = ''
-    bash autogen.sh
-    ./configure --target=linux
-    make
+  preConfigure = ''
+    ${stdenv.shell} autogen.sh
   '';
 
+  configureFlags = [
+    "--target=linux"
+    "--enable-system-catch"
+  ];
+
   installPhase = ''
     install -Dm555 ./giada $out/bin/giada
   '';
