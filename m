From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.droidcam-obs: 2.5.1 -> 2.5.2
Date: Sat, 02 Jan 2027 06:38:14 +0000
Message-ID: <610452.patch.50fb14d22c3c@nixpkgs.nixlore.dev>
In-Reply-To: <610452@nixpkgs.nixlore.dev>
References: <610452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610452/commits/50fb14d22c3ce30c3c44c739ea6589053541781e
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/droidcam-obs/package.nix              | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/droidcam-obs/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/droidcam-obs/package.nix
index 29a301ea7c76..5ee01ee26c7c 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/droidcam-obs/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/droidcam-obs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   obs-studio,
   ffmpeg,
   libjpeg,
@@ -13,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam-obs";
-  version = "2.5.1";
+  version = "2.5.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,9 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dev47apps";
     repo = "droidcam-obs-plugin";
     tag = finalAttrs.version;
-    hash = "sha256-T7CQrjQK5OV1bgqa2il9snsK7nScuVhV06NuX2SoIeI=";
+    hash = "sha256-1Ozr3JhwjAiwKA+VNzbbFIexBUV7eUgM7odHnb0coE4=";
   };
 
+  patches = [
+    # Fix build: "'TCP_NODELAY' was not declared in this scope"
+    # Remove when updating past 2.5.2
+    (fetchpatch {
+      name = "add-missing-netinet-tcp-include.patch";
+      url = "https://github.com/dev47apps/droidcam-obs-plugin/commit/ed7128ec27a620f927b06c60f540fcaf643fb10e.patch";
+      hash = "sha256-jJ5irOB/IccmDaCl6ggvRJTfilngwW73HHix897rVGY=";
+    })
+  ];
+
   preBuild = ''
     mkdir ./build
   '';
