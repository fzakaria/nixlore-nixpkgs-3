From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] build{Dart,Flutter}Application: enable strictDeps, use structuredAttrs instead of passAsFile
Date: Thu, 26 Nov 2026 14:41:23 +0000
Message-ID: <593662.patch.79acfde75986@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/79acfde7598652d0da576ae7919697ccbcc43e3f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144123.frOBQGjW4dFxLB-s9TGHctm5C9doU-l_RXHdpIOwv-8@z>

---
 .../dart/build-dart-application/default.nix   | 21 ++++++++++++++++---
 .../build-dart-application/generators.nix     |  4 ++++
 .../build-flutter-application.nix             |  4 ++++
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index d86a3255430e..9fd75cbd230b 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -79,6 +79,11 @@ lib.extendMkDerivation {
               __structuredAttrs = true;
             } ''yq . '${autoPubspecLock}' > "$out"''
           ),
+
+      strictDeps ? true,
+
+      __structuredAttrs ? true,
+
       ...
     }:
     let
@@ -201,16 +206,26 @@ lib.extendMkDerivation {
           # Ensure that we inherit the propagated build inputs from the dependencies.
           builtins.attrValues pubspecLockData.dependencySources;
 
+      __structuredAttrs =
+        if args.__structuredAttrs or false then
+          lib.warn "Explicitly setting `__structuredAttrs = true;` for Dart/Flutter package ${args.pname}-${args.version} is redundant" __structuredAttrs
+        else
+          __structuredAttrs;
+
+      strictDeps =
+        if args.strictDeps or false then
+          lib.warn "Explicitly setting `strictDeps = true;` for Dart/Flutter package ${args.pname}-${args.version} is redundant" strictDeps
+        else
+          strictDeps;
+
       preConfigure = args.preConfigure or "" + ''
-        ln -sf "$pubspecLockFilePath" pubspec.lock
+        printf "%s" "$pubspecLockFile" > pubspec.lock
       '';
 
       # When stripping, it seems some ELF information is lost and the dart VM cli
       # runs instead of the expected program. Don't strip if it's an exe output.
       dontStrip = args.dontStrip or (dartOutputType == "exe");
 
-      passAsFile = [ "pubspecLockFile" ];
-
       passthru = {
         pubspecLock = pubspecLockData;
       }
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index 409de4cb5d4f..576f464de492 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -66,6 +66,8 @@ let
             yq
           ];
 
+        strictDeps = true;
+
         dontBuild = true;
 
         installPhase =
@@ -89,6 +91,8 @@ let
 
             runHook postInstall
           '';
+
+        __structuredAttrs = true;
       }
     );
 in
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 956189896700..b98c93c359f2 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -181,6 +181,10 @@ lib.extendMkDerivation {
       linux = universal // {
         outputs = universal.outputs or [ ] ++ [ "debug" ];
 
+        depsBuildBuild = [
+          pkg-config
+        ];
+
         nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
           wrapGAppsHook3
 
