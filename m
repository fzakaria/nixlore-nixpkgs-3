From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] apple-sdk: add unlisted framework dependencies
Date: Thu, 12 Jan 2017 08:29:11 +0000
Message-ID: <21829.patch.66ab10cf385a@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829/commits/66ab10cf385a63b4bdd3bdd8bfa43f257b0a49ab
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 3ecb35114220..0e68c3efe7eb 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -6,7 +6,7 @@
 
 with frameworks; with libs; {
   AGL                     = [ Carbon OpenGL ];
-  AVFoundation            = [ ApplicationServices CoreGraphics ];
+  AVFoundation            = [ ApplicationServices CoreGraphics CoreMedia MediaToolbox ];
   AVKit                   = [];
   Accounts                = [];
   AddressBook             = [ Carbon CF ];
@@ -68,7 +68,7 @@ with frameworks; with libs; {
   Kernel                  = [ CF IOKit ];
   LDAP                    = [];
   LatentSemanticMapping   = [ Carbon CF ];
-  MapKit                  = [];
+  MapKit                  = [ CoreLocation ];
   MediaAccessibility      = [ CF CoreGraphics CoreText QuartzCore ];
   MediaToolbox            = [ AudioToolbox CF CoreMedia ];
   NetFS                   = [ CF ];
@@ -85,7 +85,7 @@ with frameworks; with libs; {
   QuickTime               = [ ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore ];
   Ruby                    = [];
   RubyCocoa               = [];
-  SceneKit                = [];
+  SceneKit                = [ GLKit ];
   ScreenSaver             = [];
   Scripting               = [];
   ScriptingBridge         = [];
@@ -114,6 +114,6 @@ with frameworks; with libs; {
   IOBluetooth         = [ IOKit ];
   JavaVM              = [];
   OpenDirectory       = [];
-  Quartz              = [ QuickLook QTKit ];
+  Quartz              = [ QuickLook QTKit ImageCaptureCore ];
   QuartzCore          = [ ApplicationServices CF CoreVideo OpenCL ];
 }
