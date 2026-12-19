From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] wordwarvi: 1.0.4-unstable-2025-08-25 -> 1.0.4-unstable-2026-11-24
Date: Sat, 19 Dec 2026 09:39:08 +0000
Message-ID: <604580.patch.1f81aae1f6bb@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/1f81aae1f6bb1cbffe5d3dafe98acbee32610eb1
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wo/wordwarvi/package.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/wo/wordwarvi/package.nix b/pkgs/by-name/wo/wordwarvi/package.nix
index bf7d63a3fdc5..6b847cc71d9c 100644
--- a/pkgs/by-name/wo/wordwarvi/package.nix
+++ b/pkgs/by-name/wo/wordwarvi/package.nix
@@ -2,35 +2,23 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchDebianPatch,
   pkg-config,
-  portaudio,
   libvorbis,
-  gtk3,
+  SDL2,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wordwarvi";
-  version = "1.0.4-unstable-2025-08-25";
+  version = "1.0.4-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "smcameron";
     repo = "wordwarvi";
-    rev = "3611fca0158b20610daa0e5ce9ed86e197660c37";
-    hash = "sha256-6mwB54FHcneCf9CmwRMRrORwhhCrkxZTfQ97/c49uMo=";
+    rev = "b3899383d239db3b300fb5a5e43956f35e74f922";
+    hash = "sha256-EF7R2PlfRG/b0pKm3QeJ1E5kys4tlNSKBgXRSj8YBlg=";
   };
 
-  patches = [
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname;
-      version = "1.0.4";
-      debianRevision = "3";
-      patch = "Port-to-GTK-3.patch";
-      hash = "sha256-x68mXETSklcwCi/3IaQTXNWW1q/RYeAwcxQ7U9oFaLw=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace Makefile --replace-fail '/bin/rm' 'rm'
   '';
@@ -42,9 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    portaudio
     libvorbis
-    gtk3
+    SDL2
   ];
 
   makeFlags = [
