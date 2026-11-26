From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] cwtch-ui: modernize
Date: Thu, 26 Nov 2026 14:41:46 +0000
Message-ID: <593662.patch.82d03c0acfbc@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/82d03c0acfbc0012bd85ed72c50421d52a994266
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144146.wh02QzaruvRToUsm4ikhdJO97SGIxYmjpDifzY0RPZ4@z>

---
 pkgs/by-name/cw/cwtch-ui/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 1cad11da8cf1..25e2a528e84b 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -11,18 +11,16 @@
   dart,
 }:
 
-let
+flutter344.buildFlutterApplication (finalAttrs: {
+  pname = "cwtch-ui";
+
   version = "1.17.2";
   # This Gitea instance has archive downloads disabled, so: fetchgit
   src = fetchgit {
     url = "https://git.openprivacy.ca/cwtch.im/cwtch-ui";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UA3XDAo1kiKnCvB2en4y+L5tgtD18+DsmTnaL8OY5+c=";
   };
-in
-flutter344.buildFlutterApplication {
-  pname = "cwtch-ui";
-  inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -30,7 +28,7 @@ flutter344.buildFlutterApplication {
 
   flutterBuildFlags = [
     "--dart-define"
-    "BUILD_VER=${version}"
+    "BUILD_VER=${finalAttrs.version}"
     "--dart-define"
     "BUILD_DATE=1980-01-01-00:00"
   ];
@@ -55,7 +53,7 @@ flutter344.buildFlutterApplication {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit src;
+          inherit (finalAttrs) src;
           nativeBuildInputs = [ yq-go ];
         }
         ''
@@ -91,4 +89,4 @@ flutter344.buildFlutterApplication {
     platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.gmacon ];
   };
-}
+})
