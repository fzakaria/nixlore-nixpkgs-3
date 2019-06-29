From: "Matthias Totschnig" <matthias@totschnig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redshift-wlroots: init at 1.12
Date: Sat, 29 Jun 2019 18:36:21 +0000
Message-ID: <63926.patch.4feebb669c76@nixpkgs.nixlore.dev>
In-Reply-To: <63926@nixpkgs.nixlore.dev>
References: <63926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63926/commits/4feebb669c763ca7be68ff58ccf0a2feba34d314
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 13 ++++++++++---
 pkgs/top-level/all-packages.nix             | 16 +++++++++++-----
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index d8512754f6a7..aeac45fa02b4 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -9,18 +9,25 @@
 , withGeolocation ? true
 , withCoreLocation ? withGeolocation && stdenv.isDarwin, CoreLocation, Foundation, Cocoa
 , withGeoclue ? withGeolocation && stdenv.isLinux, geoclue
+
+, wlrootsSupport ? false
 }:
 
 stdenv.mkDerivation rec {
-  name = "redshift-${version}";
+  name = "redshift${stdenv.lib.optionalString wlrootsSupport "-wlroots"}-${version}";
   version = "1.12";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitHub (if wlrootsSupport then {
+    owner = "minus7";
+    repo = "redshift";
+    rev = "eecbfedac48f827e96ad5e151de8f41f6cd3af66";
+    sha256 = "0rs9bxxrw4wscf4a8yl776a8g880m5gcm75q06yx2cn3lw2b7v22";
+  } else {
     owner = "jonls";
     repo = "redshift";
     rev = "v${version}";
     sha256 = "12cb4gaqkybp4bkkns8pam378izr2mwhr2iy04wkprs2v92j7bz6";
-  };
+  });
 
   patches = [
     # https://github.com/jonls/redshift/pull/575
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70cce050b2fa..a35a7c1b4bf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22290,11 +22290,17 @@ in
 
   plasma-applet-volumewin7mixer = libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer { };
 
-  redshift = callPackage ../applications/misc/redshift {
-    inherit (python3Packages) python pygobject3 pyxdg wrapPython;
-    inherit (darwin.apple_sdk.frameworks) CoreLocation ApplicationServices Foundation Cocoa;
-    geoclue = geoclue2;
-  };
+  inherit (let
+    args = {
+      inherit (python3Packages) python pygobject3 pyxdg wrapPython;
+      inherit (darwin.apple_sdk.frameworks) CoreLocation ApplicationServices Foundation Cocoa;
+      geoclue = geoclue2;
+    };
+    package = callPackage ../applications/misc/redshift;
+  in {
+    redshift = package args;
+    redshift-wlroots = package (args // { wlrootsSupport = true; });
+  }) redshift redshift-wlroots;
 
   redshift-plasma-applet = libsForQt5.callPackage ../applications/misc/redshift-plasma-applet { };
 
