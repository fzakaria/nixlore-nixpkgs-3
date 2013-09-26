From: "Jonas Hoersch" <coroa@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autorandr: make the dependencies on xrandr and disper configurable by enableX params
Date: Thu, 26 Sep 2013 10:01:29 +0000
Message-ID: <1013.patch.683310e05e7e@nixpkgs.nixlore.dev>
In-Reply-To: <1013@nixpkgs.nixlore.dev>
References: <1013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1013/commits/683310e05e7eb9351b24e9a824f1fb3bf5ae0c3a
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autorandr/default.nix | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix       |  1 -
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
index 5146be248da0..d9a727e8a09d 100644
--- a/pkgs/tools/misc/autorandr/default.nix
+++ b/pkgs/tools/misc/autorandr/default.nix
@@ -1,4 +1,11 @@
-{ fetchgit, stdenv, disper ? null, xrandr, xdpyinfo }:
+{ fetchgit
+, stdenv
+, enableXRandr ? true, xrandr ? null
+, enableDisper ? false, disper ? null
+, xdpyinfo }:
+
+assert enableXRandr -> xrandr != null;
+assert enableDisper -> disper != null;
 
 let
   rev = "4f5e2401ef";
@@ -13,11 +20,9 @@ in
 
     patchPhase = ''
       substituteInPlace "autorandr" \
-        --replace "/usr/bin/xrandr" "${xrandr}/bin/xrandr" \
+        --replace "/usr/bin/xrandr" "${if enableXRandr then xrandr else "/nowhere"}/bin/xrandr" \
+        --replace "/usr/bin/disper" "${if enableDisper then disper else "/nowhere"}/bin/disper" \
         --replace "/usr/bin/xdpyinfo" "${xdpyinfo}/bin/xdpyinfo"
-    '' + stdenv.lib.optionalString (disper != null) ''
-      substituteInPlace "autorandr"
-        --replace "/usr/bin/disper" "${disper}/bin/disper"
     '';
 
     installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c9b84581796..b045f2124035 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -497,7 +497,6 @@ let
 
   autorandr = callPackage ../tools/misc/autorandr {
     inherit (xorg) xrandr xdpyinfo;
-    disper = null;
   };
 
   avahi = callPackage ../development/libraries/avahi {
