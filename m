From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.dolphin: 0-unstable-2026-12-13 -> 0-unstable-2027-01-01
Date: Sat, 02 Jan 2027 08:54:41 +0000
Message-ID: <610491.patch.3087ae9e04ad@nixpkgs.nixlore.dev>
In-Reply-To: <610491@nixpkgs.nixlore.dev>
References: <610491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610491/commits/3087ae9e04ad1388c7b5f7558bd4a385658a10ae
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot (claude-opus-5.6)
---
 .../li/libretroPackages/cores/dolphin.nix        | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index d76b76ba3ddb..054c971c90c6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -19,15 +19,24 @@
   pkg-config,
   udev,
 }:
+let
+  # Keep in sync with GIT_TAG in Externals/mGBA/CMakeLists.txt
+  mgba-src = fetchFromGitHub {
+    owner = "mgba-emu";
+    repo = "mgba";
+    rev = "0b40863f64d0940f333fa1c638e75f86f8a26a33";
+    hash = "sha256-ZyeLpAXFDGhuAd55hOZSEdaBEI3yuuJgUwgqVS7YkdA=";
+  };
+in
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-12-13";
+  version = "0-unstable-2027-01-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "255dd775a7b32dd3f92fb6f82a82d2bcf93f8bc0";
-    hash = "sha256-wS3X13pXUuv9XKPa6CuF20FsbAEOJjkjdObMM2AOfaw=";
+    rev = "5340d34335548e43f7b72ba7e2ac4b0376333498";
+    hash = "sha256-1hzKnTwbP+f5pmpe8Ic0LJQA9kCu/vWjYMHe4bV17eY=";
     fetchSubmodules = true;
   };
 
@@ -73,6 +82,7 @@ mkLibretroCore {
     #
     # > Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
     (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_MGBA" "${mgba-src}")
   ];
 
   meta = {
