From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mrtrix3: Pass qt5 dependencies explicitly.
Date: Mon, 15 Jan 2018 08:06:44 +0000
Message-ID: <33892.patch.1a96ee3b3853@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/1a96ee3b3853be485922e63cbd677115c9329fda
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mrtrix/default.nix | 10 ++++++----
 pkgs/top-level/all-packages.nix                      |  2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
index 0059f50ee69e..abef8497f820 100644
--- a/pkgs/applications/science/biology/mrtrix/default.nix
+++ b/pkgs/applications/science/biology/mrtrix/default.nix
@@ -3,7 +3,9 @@
 , python2Packages
 , eigen
 , mesa
-, qt56
+, qmake
+, qtscript
+, qtsvg
 , x11
 , zlib
 }:
@@ -20,15 +22,15 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    qt56.qmake
-    qt56.qtscript
+    qmake
   ];
   buildInputs = [
     python2Packages.python
     python2Packages.numpy
     eigen
     mesa
-    qt56.qtsvg
+    qtscript
+    qtsvg
     x11
     zlib
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7422894a981c..cf69b1d22c5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18870,7 +18870,7 @@ with pkgs;
 
   mrbayes = callPackage ../applications/science/biology/mrbayes { };
 
-  mrtrix3 = callPackage ../applications/science/biology/mrtrix { };
+  mrtrix3 = qt5.callPackage ../applications/science/biology/mrtrix { };
 
   minc-tools = callPackage ../applications/science/biology/minc-tools { };
 
