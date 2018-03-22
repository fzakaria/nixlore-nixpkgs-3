From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bazel: enable Darwin building
Date: Thu, 22 Mar 2018 03:57:17 +0000
Message-ID: <37608.patch.e398d60f7cb9@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608/commits/e398d60f7cb9e99de9ef73fbed1bc7ebfa843130
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hacky method to solidify NIX_* env vars as Bazel does not pass these through when calling cc/cxx
---
 .../tools/build-managers/bazel/default.nix    | 25 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index a43985727bf9..cc2519dbcc93 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -1,4 +1,6 @@
 { stdenv, lib, fetchurl, jdk, zip, unzip, bash, writeScriptBin, coreutils, makeWrapper, which, python
+, CoreServices
+
 # Always assume all markers valid (don't redownload dependencies).
 # Also, don't clean up environment variables.
 , enableNixHacks ? false
@@ -13,7 +15,7 @@ stdenv.mkDerivation rec {
     description = "Build tool that builds code quickly and reliably";
     license = licenses.asl20;
     maintainers = [ maintainers.philandstuff ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 
   name = "bazel-${version}";
@@ -45,7 +47,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     jdk
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ CoreServices ];
 
   nativeBuildInputs = [
     zip
@@ -60,8 +62,21 @@ stdenv.mkDerivation rec {
   # detector (see com.google.devtools.build.lib.skyframe.FileFunction).
   # Change this to $(mktemp -d) as soon as we figure out why.
 
-  buildPhase = ''
+  # Darwin-only hacks to work around Bazel calling CC without NIX_* env vars, which provide framework paths
+  buildPhase = (lib.optionalString stdenv.isDarwin ''
+    echo "#!${customBash}/bin/bash" >> cc.sh
+    chmod +x cc.sh
+    export CC=$(pwd)/cc.sh
+    export CXX=$(pwd)/cxx.sh
+    declare -px >> cc.sh
+    cp cc.sh cxx.sh
+
+    echo "clang \"\$@\" || clang++ \"\$@\" " >> cc.sh
+    echo "export isCpp=1; export cppInclude=1" >> cxx.sh
+    echo "clang++ \"\$@\"" >> cxx.sh
+  '') + ''
     export TMPDIR=/tmp
+
     ./compile.sh
     ./output/bazel --output_user_root=/tmp/.bazel build //scripts:bash_completion \
       --spawn_strategy=standalone \
@@ -70,8 +85,8 @@ stdenv.mkDerivation rec {
   '';
 
   # Build the CPP and Java examples to verify that Bazel works.
-
-  doCheck = true;
+  # This is disabled on Darwin due to Bazel mangling calls to CC/LD
+  doCheck = (!stdenv.isDarwin);
   checkPhase = ''
     export TEST_TMPDIR=$(pwd)
     ./output/bazel test --test_output=errors \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c5bc5fd2804..bb4c3fae9713 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7462,7 +7462,9 @@ with pkgs;
   bam = callPackage ../development/tools/build-managers/bam {};
 
   bazel_0_4 = callPackage ../development/tools/build-managers/bazel/0.4.nix { };
-  bazel = callPackage ../development/tools/build-managers/bazel { };
+  bazel = callPackage ../development/tools/build-managers/bazel {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   buildBazelPackage = callPackage ../build-support/build-bazel-package { };
 
