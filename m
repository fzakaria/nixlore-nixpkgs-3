From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] build{Dart,Flutter}Application: add backward compatibility for extraWrapProgramArgs
Date: Thu, 26 Nov 2026 14:41:25 +0000
Message-ID: <593662.patch.3ead4e3bee6d@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/3ead4e3bee6ddd55d798e76152b5a6062f308243
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144125.Pz3oPMSKJyHPwxAfI8IFVyZHxwRz2v_Lh6nx6X7C_m4@z>

---
 .../dart/build-dart-application/default.nix   | 21 ++++++++++++++++++-
 .../build-flutter-application.nix             | 15 ++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 2c4ab66e2ab3..c6b017584ebf 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -87,7 +87,26 @@ lib.extendMkDerivation {
       ...
     }:
     let
-      generators = callPackage ./generators.nix { inherit dart; } { buildDrvArgs = args; };
+      extraWrapProgramArgs =
+        if lib.types.str.check extraWrapProgramArgs then
+          lib.warn "Passing a string to extraWrapProgramArgs is deprecated, use a list of arguments instead" (
+            lib.splitStringBy (
+              _prev: cur:
+              builtins.elem cur [
+                " "
+                "\t"
+                "\n"
+              ]
+            ) false (lib.trim extraWrapProgramArgs)
+          )
+        else
+          extraWrapProgramArgs;
+
+      generators = callPackage ./generators.nix { inherit dart; } {
+        buildDrvArgs = args // {
+          inherit extraWrapProgramArgs;
+        };
+      };
 
       pubspecLockFile = builtins.toJSON pubspecLock;
       pubspecLockData = pub2nix.readPubspecLock {
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 1610dae29707..06514735c87a 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -247,7 +247,20 @@ lib.extendMkDerivation {
 
         dontWrapGApps = true;
 
-        inherit extraWrapProgramArgs;
+        extraWrapProgramArgs =
+          if lib.types.str.check extraWrapProgramArgs then
+            lib.warn "Passing a string to extraWrapProgramArgs is deprecated, use a list of arguments instead" (
+              lib.splitStringBy (
+                _prev: cur:
+                builtins.elem cur [
+                  " "
+                  "\t"
+                  "\n"
+                ]
+              ) false (lib.trim extraWrapProgramArgs)
+            )
+          else
+            extraWrapProgramArgs;
 
         preFixup = ''
           extraWrapProgramArgs=("''${gappsWrapperArgs[@]}" "''${extraWrapProgramArgs[@]}")
