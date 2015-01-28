From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kf56, plasma52: use ordinary stdenv
Date: Wed, 28 Jan 2015 15:08:23 +0000
Message-ID: <6029.patch.aa308252ac8f@nixpkgs.nixlore.dev>
In-Reply-To: <6029@nixpkgs.nixlore.dev>
References: <6029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6029/commits/aa308252ac8ff9f2cfde1038b10f9287c1b1b9fc
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.2/default.nix | 4 ----
 pkgs/top-level/all-packages.nix      | 8 ++------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/plasma-5.2/default.nix b/pkgs/desktops/plasma-5.2/default.nix
index 28bdc26bd4e6..4646fda268d9 100644
--- a/pkgs/desktops/plasma-5.2/default.nix
+++ b/pkgs/desktops/plasma-5.2/default.nix
@@ -127,10 +127,6 @@ let
           substituteInPlace kcms/dateandtime/helper.cpp \
             --subst-var-by hwclock "${utillinux}/sbin/hwclock"
         '';
-        enableParallelBuilding = false;
-        NIX_CFLAGS_COMPILE =
-          (super.plasma-desktop.NIX_CFLAGS_COMPILE or "")
-          + " -Wno-error=return-type";
       };
 
       plasma-workspace = with pkgs; super.plasma-workspace // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 302033144861..de8804484819 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5814,9 +5814,7 @@ let
   kf55 = recurseIntoAttrs (callPackage ../development/libraries/kde-frameworks-5.5 {
     stdenv = overrideGCC stdenv gccStdInc;
   });
-  kf56 = recurseIntoAttrs (callPackage ../development/libraries/kde-frameworks-5.6 {
-    stdenv = overrideGCC stdenv gccStdInc;
-  });
+  kf56 = recurseIntoAttrs (callPackage ../development/libraries/kde-frameworks-5.6 {});
   kf5_latest = kf56;
   kf5_stable = kf55;
 
@@ -12462,9 +12460,7 @@ let
   plasma51 = recurseIntoAttrs (callPackage ../desktops/plasma-5.1 {
     stdenv = overrideGCC stdenv gccStdInc;
   });
-  plasma52 = recurseIntoAttrs (callPackage ../desktops/plasma-5.2 {
-    stdenv = overrideGCC stdenv gccStdInc;
-  });
+  plasma52 = recurseIntoAttrs (callPackage ../desktops/plasma-5.2 {});
   plasma5_latest = plasma52;
   plasma5_stable = plasma51;
 
