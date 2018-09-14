From: "haslersn" <haslersn@fius.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! mkspiffs: init at 0.2.3
Date: Fri, 14 Sep 2018 21:11:45 +0000
Message-ID: <46674.patch.1f8d105e7d57@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674/commits/1f8d105e7d57d94bbbbd0ccef017c4f302b08b45
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Replaced `fetchgit` by `fetchFromGitHub` with `fetchSubmodules = true;`
* Removed the args extraBuildFlags and buildConfigNames from default.nix.
  They used to set the environment variables CPPFLAGS and BUILD_CONFIG_NAME
  which can be achieved by just overriding the corresponding attributes.
* Adapted presets.nix accordingly based on Infinisil's proposal
---
 pkgs/tools/filesystems/mkspiffs/default.nix | 16 +++++-----
 pkgs/tools/filesystems/mkspiffs/presets.nix | 34 +++++++++------------
 2 files changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 4e7dc45090d0..088dfbff6f3b 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, fetchgit, git
-, extraBuildFlags ? ""
-, buildConfigName ? "generic" }:
+{ stdenv, fetchFromGitHub, git }:
 
 # We can build mkspiffs with custom CPPFLAGS by passing them in extraBuidFlags.
 # The upstream has several named presets for CPPFLAGS whose names will be passed in buildConfigName.
@@ -9,17 +7,17 @@ stdenv.mkDerivation rec {
   name = "mkspiffs-${version}";
   version = "0.2.3";
 
-  src = fetchgit {
-    url = "https://github.com/igrr/mkspiffs";
+  src = fetchFromGitHub {
+    owner = "igrr";
+    repo = "mkspiffs";
     rev = version;
-    deepClone = true;
-    sha256 = "0lgw8iyz57qc2l9nvn054cpsl3piik4n63gw7bp7rpci03xazi9j";
+    fetchSubmodules = true;
+    sha256 = "1fgw1jqdlp83gv56mgnxpakky0q6i6f922niis4awvxjind8pbm1";
   };
 
   nativeBuildInputs = [ git ];
+  buildFlags = [ "dist" ];
   installPhase = ''
-    make clean
-    make dist CPPFLAGS="${extraBuildFlags}" BUILD_CONFIG_NAME="-${buildConfigName}"
     mkdir -p $out/bin
     cp mkspiffs $out/bin
   '';
diff --git a/pkgs/tools/filesystems/mkspiffs/presets.nix b/pkgs/tools/filesystems/mkspiffs/presets.nix
index ff9a010eb199..33141c472dd0 100644
--- a/pkgs/tools/filesystems/mkspiffs/presets.nix
+++ b/pkgs/tools/filesystems/mkspiffs/presets.nix
@@ -1,24 +1,18 @@
-{ stdenv, fetchgit, git }:
+{ lib, mkspiffs }:
 
-let
-  buildMkspiffs = overrides : import ./default.nix (
-    { inherit stdenv fetchgit git; } // overrides
-  );
-in
+lib.mapAttrs (
+  name: { CPPFLAGS }:
+  mkspiffs.overrideAttrs (drv: {
+    inherit CPPFLAGS;
+    BUILD_CONFIG_NAME = "-${name}";
+  })
+) {
+  arduino-esp8266.CPPFLAGS = [
+    "-DSPIFFS_USE_MAGIC_LENGTH=0"
+    "-DSPIFFS_ALIGNED_OBJECT_INDEX_TABLES=1"
+  ];
 
-rec {
-  arduino-esp32 = buildMkspiffs {
-    extraBuildFlags = "-DSPIFFS_OBJ_META_LEN=4";
-    buildConfigName = "arduino-esp32";
-  };
+  arduino-esp32.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
 
-  esp-idf = buildMkspiffs {
-    extraBuildFlags = "-DSPIFFS_OBJ_META_LEN=4";
-    buildConfigName = "esp-idf";
-  };
-
-  arduino-esp8266 = buildMkspiffs {
-    extraBuildFlags = "-DSPIFFS_USE_MAGIC_LENGTH=0 -DSPIFFS_ALIGNED_OBJECT_INDEX_TABLES=1";
-    buildConfigName = "arduino-esp8266";
-  };
+  esp-idf.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
 }
