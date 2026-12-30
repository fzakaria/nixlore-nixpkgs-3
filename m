From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpu-screen-recorder: 6.2.4 -> 6.2.5
Date: Wed, 30 Dec 2026 22:43:52 +0000
Message-ID: <609595.patch.33083abed801@nixpkgs.nixlore.dev>
In-Reply-To: <609595@nixpkgs.nixlore.dev>
References: <609595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609595/commits/33083abed801975c7cdce34763d5d0e0ee142347
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.dec05eba.com/gpu-screen-recorder/log/?h=6.2.5&qt=range&q=6.2.4..6.2.5
Diff: https://git.dec05eba.com/gpu-screen-recorder/diff/?id=6.2.5&id2=6.2.4
---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index ae84cafb2ff8..2864b3baa82d 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "6.2.4";
+  version = "6.2.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
-    hash = "sha256-/ggiKbzUNR1Ca/4MC1jzfrsDRhKpHCb//sAaytWcMtA=";
+    hash = "sha256-RJyXi+foogRNQPlc1T6j+DygmIYSy/dqCCX2LO7iUCg=";
   };
 
   postPatch = ''
@@ -115,12 +115,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream's NVENC patch expects the versions in subprojects/{ffmpeg,nv-codec-headers}.wrap
     nv-codec-headers = nv-codec-headers-13.overrideAttrs (
       final: _: {
-        version = "13.0.19.0";
+        version = "13.1.15.0";
         src = fetchFromGitHub {
           owner = "FFmpeg";
           repo = "nv-codec-headers";
           tag = "n${final.version}";
-          hash = "sha256-nDlRBedssEiQ7WGtswFxER531jAcAmd1YA6a+pZc5gY=";
+          hash = "sha256-Kr+V64F4cnfprTC9mUqClabGcH2iwWWT9wbqLbmKV4c=";
         };
       }
     );
