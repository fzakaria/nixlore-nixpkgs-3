From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: 8.1.3-2 -> 8.1.4-1
Date: Mon, 28 Dec 2026 19:33:47 +0000
Message-ID: <608627.patch.b7f53cb74945@nixpkgs.nixlore.dev>
In-Reply-To: <608627@nixpkgs.nixlore.dev>
References: <608627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608627/commits/b7f53cb74945cde76d3cb433280ccf58ed2bb727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jellyfin/jellyfin-ffmpeg/compare/v8.1.3-2...v8.1.4-1

Changelog: https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v8.1.4-1
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index fd09a7288ff4..bca16371e8ca 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,12 +1,11 @@
 {
   ffmpeg_8-full,
   fetchFromGitHub,
-  fetchurl,
   lib,
 }:
 
 let
-  version = "8.1.3-2";
+  version = "8.1.4-1";
 in
 
 (ffmpeg_8-full.override {
@@ -15,7 +14,7 @@ in
     owner = "jellyfin";
     repo = "jellyfin-ffmpeg";
     tag = "v${version}";
-    hash = "sha256-m6A/d7WszBzAqRAVkzN0PL0do9vZlceucDBgwT5VILE=";
+    hash = "sha256-KuGYWDbpXewB2GoUaK1DSugSeUxj7Phvta9M/BOFf74=";
   };
   buildFfplay = false; # requires SDL2 which gets disabled
   buildFfprobe = true; # required by various programs like Immich
@@ -31,15 +30,6 @@ in
   (old: {
     pname = "jellyfin-ffmpeg";
 
-    patches = (old.patches or [ ]) ++ [
-      # Backport jellyfin/jellyfin-ffmpeg#806 (merged, not yet released): keep the display matrix
-      # (rotation) through the filter graph with -noautorotate. Remove on the next version bump.
-      (fetchurl {
-        url = "https://github.com/jellyfin/jellyfin-ffmpeg/raw/64bf9db0fcc51454f129eb6f8d817ad43f476695/debian/patches/0107-backport-fixes-to-preserve-display-matrix-in-filter-graph.patch";
-        hash = "sha256-NbCjHoLk2r39+Gg/z3xQoqrsKaCpe8Wpc60kuDIR/1g=";
-      })
-    ];
-
     configureFlags = old.configureFlags ++ [
       "--extra-version=Jellyfin"
     ];
