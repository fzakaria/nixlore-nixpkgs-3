From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Clean-up in all-packages.nix
Date: Sat, 11 Oct 2014 10:19:49 +0000
Message-ID: <4472.patch.9cc6b1bd7d4d@nixpkgs.nixlore.dev>
In-Reply-To: <4472@nixpkgs.nixlore.dev>
References: <4472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4472/commits/9cc6b1bd7d4d3626ae65287cffa48fbac7e73feb
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bdb846bee2d..18ab291ff21e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5266,10 +5266,7 @@ let
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix { };
 
   harfbuzz = callPackage ../development/libraries/harfbuzz { };
-  harfbuzz-icu = callPackage ../development/libraries/harfbuzz {
-    withIcu = true;
-    withGraphite2 = true;
-  };
+  harfbuzz-icu = harfbuzz.override { withIcu = true; withGraphite2 = true; };
 
   hawknl = callPackage ../development/libraries/hawknl { };
 
@@ -6741,9 +6738,9 @@ let
 
   webkit = webkitgtk;
 
-  webkitgtk = let pango_    = pango.override { harfbuzz = harfbuzz-icu; };
-                  gtk2_     = gtk2.override { pango = pango_; };
-                  gtk3_     = gtk3.override { pango = pango_; };
+  webkitgtk = let pango_ = pango.override { harfbuzz = harfbuzz-icu; };
+                  gtk2_  = gtk2.override { pango = pango_; };
+                  gtk3_  = gtk3.override { pango = pango_; };
               in callPackage ../development/libraries/webkitgtk {
     harfbuzz = harfbuzz-icu;
     inherit (xorg) libpthreadstubs;
@@ -9629,7 +9626,7 @@ let
   ldcpp = callPackage ../applications/networking/p2p/ldcpp {
     inherit (gnome) libglade;
   };
-  
+
   libowfat = callPackage ../development/libraries/libowfat { };
 
   librecad = callPackage ../applications/misc/librecad { };
@@ -11793,22 +11790,22 @@ let
   ### SCIENCE / PHYSICS
 
   geant4 = callPackage ../development/libraries/physics/geant4 {
-    enableMultiThreading = true; 
+    enableMultiThreading = true;
     enableG3toG4         = false;
     enableInventor       = false;
     enableGDML           = false;
     enableQT             = false;
     enableXM             = false;
-    enableOpenGLX11      = true; 
+    enableOpenGLX11      = true;
     enableRaytracerX11   = false;
 
-    # Optional system packages, otherwise internal GEANT4 packages are used. 
-    clhep = null; 
+    # Optional system packages, otherwise internal GEANT4 packages are used.
+    clhep = null;
     expat = expat;
-    zlib  = null; 
+    zlib  = null;
 
     # For enableGDML.
-    xercesc = null; 
+    xercesc = null;
 
     # For enableQT.
     qt = null; # qt4SDK or qt5SDK
