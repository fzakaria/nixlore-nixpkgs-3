From: "Artjom Vejsel" <akawolf0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt4SDK/qt5SDK: delete (see #9342)
Date: Wed, 19 Aug 2015 14:45:23 +0000
Message-ID: <9343.patch.e4410bfd8565@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343/commits/e4410bfd8565ce317d31e4a670ba50ebbfec74df
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b27ca65f7943..750c3b8484e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7948,11 +7948,6 @@ let
     developerBuild = true;
   });
 
-  qt4SDK = qtcreator.override {
-    sdkBuild = true;
-    qtLib = qt48Full;
-  };
-
   qt53 = callPackage ../development/libraries/qt-5/5.3 {
     mesa = mesa_noglu;
     cups = if stdenv.isLinux then cups else null;
@@ -7972,12 +7967,6 @@ let
     developerBuild = true;
   });
 
-  qt5SDK = qtcreator.override {
-    sdkBuild = true;
-    qtLib = qt5Full;
-    withDocumentation = true;
-  };
-
   qtcreator = callPackage ../development/qtcreator {
     qtLib = qt5Full; # 3.4 only supports qt5; TODO: use modularized qt>=5.4
     withDocumentation = true;
