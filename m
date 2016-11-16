From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mesa: add 13.1.0 from git
Date: Wed, 16 Nov 2016 00:11:46 +0000
Message-ID: <20454.patch.588dc73e1fd9@nixpkgs.nixlore.dev>
In-Reply-To: <20454@nixpkgs.nixlore.dev>
References: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454/commits/588dc73e1fd9bf96f1ea04963611fd0748b0c803
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 18 ++++++++++++++++--
 pkgs/development/libraries/mesa/generic.nix |  8 ++++----
 pkgs/top-level/all-packages.nix             |  3 ++-
 3 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index cbd23959bd01..8261512213d3 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -1,7 +1,11 @@
 { stdenv
 , callPackage
 , substituteAll
+, fetchgit
 , systemd
+, bison
+, flex
+, llvmPackages-svn
 , grsecEnabled ? false
 , enableTextureFloats ? false # Texture floats are patented, see docs/patents.txt
 , ...
@@ -15,12 +19,22 @@ let
 in {
 
   mesa_13_0_2 = common {
-    version = "13.0.0";
+    version = "13.0.2";
     sha256 = "a6ed622645f4ed61da418bf65adde5bcc4bb79023c36ba7d6b45b389da4416d5";
-    enableRadv = true;
+  };
+
+  mesa_13_1_0-git = common {
+    version = "13.1.0-dev";
+    src = fetchgit {
+      url = "git://anongit.freedesktop.org/mesa/mesa";
+      rev = "9fe3f2649ea20d3ab736475faec6209fc3ff7c66";
+      sha256 = "0i9nlpv694rs7cw1k6qg1plvangjbhqnmbysy7ba8pm5a9x65c4g";
+    };
     extraPatches = [
       ./vulkan-icd-paths.patch
     ];
+    llvmPackages = llvmPackages-svn;
+    buildInputs = [ bison flex ];
   };
 
 }
diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
index 734426bf99de..af5e636d6c75 100644
--- a/pkgs/development/libraries/mesa/generic.nix
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -6,10 +6,10 @@
 , grsecEnabled ? false
 , enableTextureFloats ? false # Texture floats are patented, see docs/patents.txt
 , version
-, sha256
+, sha256 ? null
 , extraPatches ? []
 , ...
-}:
+} @args :
 
 
 /** Packaging design:
@@ -36,14 +36,14 @@ let
 in stdenv.mkDerivation {
   name = "mesa-noglu-${version}";
 
-  src = fetchurl {
+  src = args.src or (fetchurl {
     urls = [
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
       "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
       "https://launchpad.net/mesa/trunk/${version}/+download/mesa-${version}.tar.xz"
     ];
     inherit sha256;
-  };
+  });
 
   prePatch = "patchShebangs .";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9dc14a19300..20e4908da4c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8598,7 +8598,8 @@ in
     grsecEnabled = true;
     llvmPackages = llvmPackages_39;
   })
-    mesa_13_0_2;
+    mesa_13_0_2
+    mesa_13_1_0-git;
 
   mesa_current = mesa_13_0_2;
 
