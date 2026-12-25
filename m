From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcanberra_kde: remove
Date: Fri, 25 Dec 2026 18:39:03 +0000
Message-ID: <607334.patch.07712e9670fa@nixpkgs.nixlore.dev>
In-Reply-To: <607334@nixpkgs.nixlore.dev>
References: <607334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607334/commits/07712e9670fac2d033559d84837ab931a39bf117
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libcanberra_kde` had no in-tree callers left in Nixpkgs. Its condition
(`config.kde_runtime.libcanberraWithoutGTK or true`) also always
evaluated to `true`, making the `libcanberra-gtk2` fallback dead code
(and `libcanberra-gtk2` has since been removed and now throws).

Downstream callers should use `libcanberra` directly.
---
 pkgs/top-level/all-packages.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0627a831c279..69d5e862eded 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5381,12 +5381,6 @@ with pkgs;
 
   libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };
 
-  libcanberra_kde =
-    if (config.kde_runtime.libcanberraWithoutGTK or true) then
-      pkgs.libcanberra
-    else
-      pkgs.libcanberra-gtk2;
-
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
   libdbi-drivers-base = libdbi-drivers.override {
