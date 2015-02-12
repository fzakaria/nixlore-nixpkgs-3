From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpx-git: bump commit & disable high bitdepth builds on i686
Date: Thu, 12 Feb 2015 21:11:41 +0000
Message-ID: <6323.patch.3269e202b169@nixpkgs.nixlore.dev>
In-Reply-To: <6323@nixpkgs.nixlore.dev>
References: <6323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6323/commits/3269e202b1691e9df5365dee30966934dc3ab5cb
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvpx/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvpx/git.nix b/pkgs/development/libraries/libvpx/git.nix
index 826205cf4d80..fd7f9150e1dc 100644
--- a/pkgs/development/libraries/libvpx/git.nix
+++ b/pkgs/development/libraries/libvpx/git.nix
@@ -85,8 +85,8 @@ stdenv.mkDerivation rec {
     url = "https://chromium.googlesource.com/webm/libvpx";
   /* DO NOT under any circumstance ever just bump the git commit without
      confirming changes have not been made to the configure system */
-    rev = "aa6db39a173a1f69d9d80e578bc5ca0a06d0bac3"; # 2015-2-6
-    sha256 = "1d6lf3hksk59f50wkjidbmbglwppl5kqwmbsbi3ba83xbbpz84yp";
+    rev = "f4c29ae9ea16c502c980a81ca9683327d5051929"; # 2015-2-12
+    sha256 = "1d5m3dryfdrsf3mi6bcbsndyhihzksqalzfvi21fbxxkk1imsb9x";
   };
 
   patchPhase = ''
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
     (mkFlag temporalDenoisingSupport "temporal-denoising")
     (mkFlag vp9TemporalDenoisingSupport "vp9-temporal-denoising")
     (mkFlag coefficientRangeCheckingSupport "coefficient-range-checking")
-    (mkFlag vp9HighbitdepthSupport "vp9-highbitdepth")
+    (mkFlag (vp9HighbitdepthSupport && !stdenv.isi686) "vp9-highbitdepth")
     (mkFlag experimentalSupport "experimental")
     # Experimental features
     (mkFlag experimentalSpatialSvcSupport "spatial-svc")
