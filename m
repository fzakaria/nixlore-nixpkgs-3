From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] include fly into pipeline resource
Date: Wed, 09 Jan 2019 07:45:30 +0000
Message-ID: <53691.patch.2211f80ebf2b@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/2211f80ebf2b839839c80aca5da8b6d2e5df05aa
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse-pipeline-resource/default.nix        |  3 +++
 .../concourse/assets/resources/default.nix         |  4 ++--
 .../continuous-integration/concourse/default.nix   | 14 ++++++++------
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
index 2647e9278811..abdf22725c6e 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   dockerTools,
   fetchFromGitHub,
+  fly,
   pkgs,
   runCommand,
   stdenv,
@@ -24,6 +25,7 @@ let
     goPackagePath = "github.com/concourse/concourse-pipeline-resource";
     subPackages = [ "cmd/in" "cmd/out" "cmd/check" ];
     goDeps = ./deps.nix;
+    patches = [ ./fly.patch ];
   };
 
   env = buildEnv {
@@ -33,6 +35,7 @@ let
       bashInteractive
       cacert
       tzdata
+      fly
     ];
     postBuild = ''
       mkdir -p $out/opt/resource
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
index 5cb0fc057e4e..f9a5b76cd063 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
@@ -1,7 +1,7 @@
-{ callPackage }:
+{ callPackage, fly }:
 rec {
 
-  concourse-pipeline = callPackage ./concourse-pipeline-resource {};
+  concourse-pipeline = callPackage ./concourse-pipeline-resource { inherit fly; };
 
   docker-image = callPackage ./docker-image-resource {};
 
diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index 0219addffa2b..ac8c206c5ec5 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -21,7 +21,7 @@ let
     inherit src;
   };
 
-  resources = import ./assets/resources { inherit callPackage; };
+  resources = import ./assets/resources { inherit callPackage fly; };
 
   # TODO: Set this
   worker_vesion = "";
@@ -55,6 +55,12 @@ let
         maintainers = with stdenv.lib.maintainers; [ edude03 dxf ];
       };
     };
+
+  fly = buildConcourse {
+    name = "fly-unstable";
+    packages = [ "fly" ];
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+  };
 in
 {
   concourse = buildConcourse {
@@ -70,9 +76,5 @@ in
     '';
   };
 
-  fly = buildConcourse {
-    name = "fly-unstable";
-    packages = [ "fly" ];
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
-  };
+  inherit fly;
 }
