From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add qt runtime
Date: Wed, 03 Oct 2018 07:14:16 +0000
Message-ID: <47707.patch.9a413fbeb5af@nixpkgs.nixlore.dev>
In-Reply-To: <47707@nixpkgs.nixlore.dev>
References: <47707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47707/commits/9a413fbeb5aff5ae941d447cc506e738925467c7
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio/3_8.nix | 12 ------------
 pkgs/top-level/all-packages.nix         |  5 ++---
 2 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/gnuradio/3_8.nix b/pkgs/applications/misc/gnuradio/3_8.nix
index e4c14c8f5a3f..103b739672ab 100644
--- a/pkgs/applications/misc/gnuradio/3_8.nix
+++ b/pkgs/applications/misc/gnuradio/3_8.nix
@@ -21,7 +21,6 @@ pyaml, sphinx, lxml, pygobject3, pycairo, gtk3, gobjectIntrospection
 , SDL
 # Other
 , libusb1, orc, cppzmq, zeromq, doxygen, wrapGAppsHook, pango, cairo, log4cpp
-, wrapQtAppsHook
 , ccache
 }:
 
@@ -39,19 +38,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake pkgconfig git makeWrapper cppunit orc
-    wrapQtAppsHook
   ];
 
-  makeWrapperArgs = [
-    # Firstly, add all necessary QT variables
-    "\${qtWrapperArgs[@]}"
-
-    # Then, add the installed scripts/ directory to the python path
-    "--prefix" "PYTHONPATH" ":" "$out/lib/${python3Packages.python.libPrefix}/site-packages"
-
-    # Finally, move to directory that contains data
-    "--run" "\"cd $out/share/${name}\""
-  ];
 
   buildInputs = [
       cppzmq zeromq
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e29767e8597..683aa83f9e69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18982,9 +18982,8 @@ in
 
   gnss-sdr = callPackage ../applications/radio/gnss-sdr { boost=boost166; };
 
-  gnuradio_3_8  = lowPrio (qt5.callPackage ../applications/misc/gnuradio/3_8.nix {
-    inherit python3Packages;
-    inherit (python3Packages) numpy scipy matplotlib
+  gnuradio_3_8  = lowPrio (callPackage ../applications/misc/gnuradio/3_8.nix {
+    inherit (python3Packages) python3Packages numpy scipy matplotlib
 Mako pyqt5 pyopengl
 pyaml sphinx lxml pygobject3 pycairo pygtk;
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
