From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] friction-graphics: use ffmpeg_6
Date: Sat, 19 Dec 2026 20:56:48 +0000
Message-ID: <604795.patch.54e16d8ff951@nixpkgs.nixlore.dev>
In-Reply-To: <604795@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795/commits/54e16d8ff951f4aa982432a05d63ec93e554ca6b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fr/friction-graphics/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
index 9022b29f3cf9..641ccf2e89f3 100644
--- a/pkgs/by-name/fr/friction-graphics/package.nix
+++ b/pkgs/by-name/fr/friction-graphics/package.nix
@@ -4,7 +4,8 @@
   cmake,
   expat,
   fetchFromGitHub,
-  ffmpeg_4,
+  fetchpatch2,
+  ffmpeg_6,
   fontconfig,
   freetype,
   glib,
@@ -35,6 +36,15 @@ clangStdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # https://github.com/friction2d/friction/pull/837
+    (fetchpatch2 {
+      name = "ffmpeg-6.patch";
+      url = "https://github.com/friction2d/friction/commit/d3815dbaa0898cc52f3b9d692a5b89f093a51952.patch?full_index=1";
+      hash = "sha256-aL5dSjJwNHAMQxn5OOsjlbP+a8NIV6LBjrl56sEniss=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -48,7 +58,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     expat
-    ffmpeg_4
+    ffmpeg_6
     fontconfig
     freetype
     glib
