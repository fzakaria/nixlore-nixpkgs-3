From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] stdenv: properly fix sourceRoot=.
Date: Sun, 27 Oct 2019 10:49:46 +0000
Message-ID: <72074.patch.5a4fb8d501bf@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/5a4fb8d501bfe53713407e5e594236cbf33c5697
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/spass/default.nix      |  1 -
 pkgs/data/misc/tzdata/default.nix                      |  1 -
 pkgs/data/soundfonts/fluid/default.nix                 |  1 -
 .../python-modules/bootstrapped-pip/default.nix        |  1 -
 pkgs/stdenv/generic/setup.sh                           | 10 ++++++++++
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/spass/default.nix b/pkgs/applications/science/logic/spass/default.nix
index d9ec4a5335a4..ece6f0b9f6a8 100644
--- a/pkgs/applications/science/logic/spass/default.nix
+++ b/pkgs/applications/science/logic/spass/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation {
   };
 
   sourceRoot = ".";
-  dontMakeSourcesWritable = true;
 
   nativeBuildInputs = [ bison flex ];
 
diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 51c5fab9a78b..7f07ea0ce808 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
     ];
 
   sourceRoot = ".";
-  dontMakeSourcesWritable = true;
 
   outputs = [ "out" "bin" "man" "dev" ];
   propagatedBuildOutputs = [];
diff --git a/pkgs/data/soundfonts/fluid/default.nix b/pkgs/data/soundfonts/fluid/default.nix
index e2a47d88df83..18c4160014f6 100644
--- a/pkgs/data/soundfonts/fluid/default.nix
+++ b/pkgs/data/soundfonts/fluid/default.nix
@@ -9,7 +9,6 @@ stdenv.mkDerivation {
   };
 
   sourceRoot = ".";
-  dontMakeSourcesWritable = true;
 
   installPhase = ''
     install -Dm644 "FluidR3 GM2-2.SF2" $out/share/soundfonts/FluidR3_GM2-2.sf2
diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index a9d4b399c627..23f40526637e 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -11,7 +11,6 @@ stdenv.mkDerivation rec {
 
   srcs = [ wheel.src pip.src setuptools.src ];
   sourceRoot = ".";
-  dontMakeSourcesWritable = true;
 
   dontUseSetuptoolsBuild = true;
   dontUsePipInstall = true;
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index e21698c2971e..703e48a42814 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -862,6 +862,11 @@ unpackPhase() {
         fi
     done
 
+    if [ "$sourceRoot" == "." ]; then
+      mkdir source
+      cd source
+    fi
+
     # Unpack all source archives.
     for i in "${srcs[@]}"; do
         unpackFile "$i"
@@ -897,6 +902,11 @@ unpackPhase() {
         exit 1
     fi
 
+    if [ "$sourceRoot" == "." ]; then
+      cd ..
+      sourceRoot=source
+    fi
+
     echo "source root is $sourceRoot"
 
     # By default, add write permission to the sources.  This is often
