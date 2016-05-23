From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix qgroundcontrol configure stage
Date: Mon, 23 May 2016 21:24:28 +0000
Message-ID: <15655.patch.52e8bfe85e73@nixpkgs.nixlore.dev>
In-Reply-To: <15655@nixpkgs.nixlore.dev>
References: <15655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15655/commits/52e8bfe85e737b3356194d83440a9978fe4d68ca
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to use qgroundcontrol, but couldn't install it due to
an error in the configure stage:

    ~ $ nix-shell --pure -p qgroundcontrol
    these derivations will be built:
      /nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv
    building path(s) ‘/nix/store/hqshfrdwpknbgh8cv2rjhw702wk236v0-qgroundcontrol-2.9.4’
    qmake: File exists
    _makeQtWrapperSetup
    unpacking sources
    unpacking source archive /nix/store/2rwixfzm7fj3gbqj1rs2c9p965jfxiw4-qgroundcontrol
    source root is qgroundcontrol
    patching sources
    applying patch /nix/store/9jxhwhkw7j2751wwx75g9hjx23hwhmnm-0001-fix-gcc-cmath-namespace-issues.patch
    patching file src/Vehicle/Vehicle.cc
    patching file src/comm/QGCFlightGearLink.cc
    patching file src/comm/QGCJSBSimLink.cc
    patching file src/uas/UAS.cc
    patching file src/ui/QGCDataPlot2D.cc
    configuring
    Project ERROR: You must use shadow build.
    builder for ‘/nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv’ failed with exit code 3
    error: build of ‘/nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv’ failed
    /run/current-system/sw/bin/nix-shell: failed to build all dependencies

This solution probably isn't the best or cleanest, but applying this
patch makes it build successfully for me.
---
 .../science/robotics/qgroundcontrol/default.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/robotics/qgroundcontrol/default.nix b/pkgs/applications/science/robotics/qgroundcontrol/default.nix
index cac9fef182cf..cd57909be1d9 100644
--- a/pkgs/applications/science/robotics/qgroundcontrol/default.nix
+++ b/pkgs/applications/science/robotics/qgroundcontrol/default.nix
@@ -28,7 +28,15 @@ stdenv.mkDerivation rec {
 
   patches = [ ./0001-fix-gcc-cmath-namespace-issues.patch ];
 
+  configurePhase = ''
+    mkdir build
+    cd build
+    qmake ../qgroundcontrol.pro
+  '';
+
   installPhase = ''
+    cd ..
+
     mkdir -p $out/share/applications
     cp -v qgroundcontrol.desktop $out/share/applications
     
