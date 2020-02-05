From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] distrho: remove glibc patch
Date: Wed, 05 Feb 2020 21:12:02 +0000
Message-ID: <79293.patch.df26ab92a225@nixpkgs.nixlore.dev>
In-Reply-To: <79293@nixpkgs.nixlore.dev>
References: <79293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79293/commits/df26ab92a225cf2162fd0c14b4908047f8ac924d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was updated on staging and contains the patch in its sources
now.
---
 pkgs/applications/audio/distrho/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
index c201816f5a22..36f7dcc5993f 100644
--- a/pkgs/applications/audio/distrho/default.nix
+++ b/pkgs/applications/audio/distrho/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchFromGitHub, alsaLib, fftwSinglePrec, freetype, libjack2
 , pkgconfig, ladspa-sdk, premake3
 , libX11, libXcomposite, libXcursor, libXext, libXinerama, libXrender
-, fetchpatch
 }:
 
 let
@@ -27,13 +26,6 @@ in stdenv.mkDerivation rec {
     runHook postConfigure
   '';
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/DISTRHO/DISTRHO-Ports/commit/00ad25fd574c1724bbc974308aa5e88306969009.patch";
-      sha256 = "0hdnnvn35g76q7133azwalbm1dxs8dm2yg3zjjb1kzq0x6qrazx5";
-    })
-  ];
-
   postPatch = ''
     sed -e "s#@./scripts#sh scripts#" -i Makefile
   '';
