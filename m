From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] preConfigure was not used, so i fixed it
Date: Wed, 23 Jul 2014 11:49:09 +0000
Message-ID: <3351.patch.6da22a169669@nixpkgs.nixlore.dev>
In-Reply-To: <3351@nixpkgs.nixlore.dev>
References: <3351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3351/commits/6da22a169669811727cab2b09fd8930cf6cb1896
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/box2d/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/box2d/default.nix b/pkgs/development/libraries/box2d/default.nix
index a4aa5126af56..16f6d8f5fa17 100644
--- a/pkgs/development/libraries/box2d/default.nix
+++ b/pkgs/development/libraries/box2d/default.nix
@@ -23,13 +23,16 @@ stdenv.mkDerivation rec {
     7z x ${src}
     cd Box2D_v${version}
   '';
+  sourceRoot = "Box2D";
 
-  preConfigurePhase = ''
+  preConfigurePhases = "preConfigure";
+
+  preConfigure = ''
     sed -i Box2D/Common/b2Settings.h -e 's@b2_maxPolygonVertices .*@b2_maxPolygonVertices 15@'
   '';
       
   configurePhase = ''
-    cd Box2D/Build; 
+    cd Build; 
     cmake -DBOX2D_INSTALL=ON -DBOX2D_BUILD_SHARED=ON -DCMAKE_INSTALL_PREFIX=$out ..
   '';
 
