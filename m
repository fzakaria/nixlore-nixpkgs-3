From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] apple-sdk: use impure CF with impure frameworks
Date: Tue, 20 Mar 2018 03:19:14 +0000
Message-ID: <37403.patch.2f8153febd16@nixpkgs.nixlore.dev>
In-Reply-To: <37403@nixpkgs.nixlore.dev>
References: <37403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37403/commits/2f8153febd1632e738070e22009ecbee05122839
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/default.nix    | 9 +++++++--
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 5 +----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index 2b61c606dad3..252b2a633b42 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -123,7 +123,8 @@ let
       linkFramework "${name}.framework"
     '';
 
-    propagatedBuildInputs = deps;
+    propagatedBuildInputs = deps
+      ++ stdenv.lib.optional (name != "CoreFoundation") CoreFoundation;
 
     # don't use pure CF for dylibs that depend on frameworks
     setupHook = ./framework-setup-hook.sh;
@@ -142,6 +143,9 @@ let
       platforms   = platforms.darwin;
     };
   };
+
+  CoreFoundation = framework "CoreFoundation" [];
+
 in rec {
   libs = {
     xpc = stdenv.mkDerivation {
@@ -217,7 +221,8 @@ in rec {
 
   bareFrameworks = stdenv.lib.mapAttrs framework (import ./frameworks.nix {
     inherit frameworks libs;
-    inherit (pkgs.darwin) CF cf-private libobjc;
+    inherit (pkgs.darwin) cf-private libobjc;
+    CF = CoreFoundation;
   });
 
   frameworks = bareFrameworks // overrides bareFrameworks;
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 081f713d0549..e8d8e9dd623c 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -1,4 +1,4 @@
-# Current as of 10.9
+# Current as of 10.11
 # Epic weird knot-tying happening here.
 # TODO: clean up the process for generating this and include it
 
@@ -23,9 +23,6 @@ with frameworks; with libs; {
   CalendarStore           = [];
   Cocoa                   = [ AppKit ];
   Collaboration           = [];
-  # Impure version of CoreFoundation, this should not be used unless another
-  # framework includes headers that are not available in the pure version.
-  CoreFoundation          = [];
   CoreAudio               = [ CF IOKit ];
   CoreAudioKit            = [ AudioUnit ];
   CoreData                = [];
