From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-watcher-window: support darwin
Date: Sat, 02 Jan 2027 03:45:37 +0000
Message-ID: <610419.patch.aa30962ab26b@nixpkgs.nixlore.dev>
In-Reply-To: <610419@nixpkgs.nixlore.dev>
References: <610419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610419/commits/aa30962ab26bf500ca3b530aceb29d5754fe7506
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds the swift helper upstream uses by default on macOS.
---
 .../office/activitywatch/default.nix          | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index a8b1e711010b..cccd633e8dc4 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   makeWrapper,
@@ -15,6 +16,7 @@
   xdg-utils,
   nodejs_22,
   buildNpmPackage,
+  swift,
 }:
 
 let
@@ -70,15 +72,30 @@ rec {
     pyproject = true;
     build-system = [ python3Packages.poetry-core ];
 
-    dependencies = with python3Packages; [
-      aw-client
-      python-xlib
-    ];
+    nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ swift ];
+
+    dependencies =
+      with python3Packages;
+      [ aw-client ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ python-xlib ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        pyobjc-framework-ApplicationServices
+        pyobjc-framework-CoreText
+      ];
 
     pythonRelaxDeps = [
       "python-xlib"
     ];
 
+    # OSAKit isn't packaged and only the jxa strategy uses it, not the
+    # default swift one
+    pythonRemoveDeps = lib.optionals stdenv.hostPlatform.isDarwin [ "pyobjc-framework-OSAKit" ];
+
+    preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      swiftc aw_watcher_window/macos.swift aw_watcher_window/macos_state.swift \
+        -o aw_watcher_window/aw-watcher-window-macos
+    '';
+
     pythonImportsCheck = [ "aw_watcher_window" ];
 
     # This python package's version does not match ActivityWatch's version
@@ -90,7 +107,6 @@ rec {
       maintainers = with lib.maintainers; [ huantian ];
       mainProgram = "aw-watcher-window";
       license = lib.licenses.mpl20;
-      badPlatforms = lib.platforms.darwin; # requires pyobjc-framework
     };
   };
 
