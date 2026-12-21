From: "ahbrosha" <ahbrosha@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: set SSL_CERT_FILE for the Bambu network plugin
Date: Mon, 21 Dec 2026 00:08:02 +0000
Message-ID: <605269.patch.ffeeab3780fa@nixpkgs.nixlore.dev>
In-Reply-To: <605269@nixpkgs.nixlore.dev>
References: <605269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605269/commits/ffeeab3780fadc9d4a9a9e9d73adec3c76bc01c0
X-GitHub-Login: ahbrosha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logging into a Bambu Lab account fails with "Login failed, please try again" error after entering the verification code.
The SSL_CERT_FILE path falls back to the default built-in path, causing the Bambu Lab network plugin to fail.
SSL_CERT_FILE is only set in static builds by OrcaSlicer at startup, which are turned off in the nixpkgs build.

This fix sets the variable to nixpkgs' cacert bundle, unless it's already set.

It follows the same approach as bambu-studio #498307.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/or/orca-slicer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index e62f930b0f05..95e0824164c8 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -9,6 +9,7 @@
   wrapGAppsHook3,
   assimp,
   boost186,
+  cacert,
   cereal,
   cgal,
   curl,
@@ -255,6 +256,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
       ${lib.optionalString withNvidiaGLWorkaround ''
         --set __GLX_VENDOR_LIBRARY_NAME mesa
         --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
