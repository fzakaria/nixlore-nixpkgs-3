From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/76] gfxstream: fix build on Darwin
Date: Thu, 19 Nov 2026 16:44:49 +0000
Message-ID: <590520.patch.4e7604256f34@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/4e7604256f346c5a5a8e9f95880cb50ddf7b5226
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfxstream/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gfxstream/package.nix b/pkgs/by-name/gf/gfxstream/package.nix
index 5ec352798319..005a128afddd 100644
--- a/pkgs/by-name/gf/gfxstream/package.nix
+++ b/pkgs/by-name/gf/gfxstream/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitiles,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -30,10 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./gfxstream-add-include-cstdint.patch
   ];
 
-  # Ensure that meson can find an Objective-C compiler on Darwin.
+  # Ensure that meson can find an Objective-C compiler on Darwin, and resolve pointer type errors
+  # on new, stricter, LLVM default flags
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace meson.build \
       --replace-fail "project('gfxstream_backend', 'cpp', 'c'" "project('gfxstream_backend', 'cpp', 'c', 'objc'"
+
+    substituteInPlace host/gl/glestranslator/EGL/MacNative.m \
+      --replace-fail 'IOSurfaceRef* surface = (IOSurfaceRef*)iosurface;' 'IOSurfaceRef surface = (IOSurfaceRef)iosurface;'
   '';
 
   nativeBuildInputs = [
