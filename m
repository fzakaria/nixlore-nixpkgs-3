From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] qemu: disable gnutls usage for user-only builds
Date: Thu, 24 Dec 2026 09:06:48 +0000
Message-ID: <606823.patch.f9d35d421fd4@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/f9d35d421fd4bf79b47f088d975eed91bbc68dd9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090648.n78MlYtY3OneS1hVvyCJQ9njdgly6vlZf1ziC0Xdb_0@z>

User emulators only use it for random number generation and fall back to getrandom.
This significantly reduces the file size for static emulators.
---
 pkgs/by-name/qe/qemu/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..e72fbe0f284a 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -130,6 +130,8 @@ assert lib.assertMsg (
 
 let
   hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
+  # gnutls is required for crypto support (luks) in qemu-img and system emulators
+  gnutlsSupport = !userOnly || enableTools;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -182,10 +184,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!userOnly) [ dtc ];
 
-  # gnutls is required for crypto support (luks) in qemu-img
   buildInputs = [
     glib
-    gnutls
     zlib
   ]
   ++ lib.optionals (!minimal) [
@@ -249,6 +249,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals capstoneSupport [ capstone ]
   ++ lib.optionals valgrindSupport [ valgrind-light ]
   ++ lib.optionals brlttySupport [ brltty ]
+  ++ lib.optionals gnutlsSupport [ gnutls ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
 
   # QEMU uses Meson and Ninja but still wants Make to be the entrypoint.
@@ -314,7 +315,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--disable-strip" # We'll strip ourselves after separating debug info.
-    "--enable-gnutls" # auto detection only works when building with --enable-system
+    (lib.enableFeature gnutlsSupport "gnutls") # auto detection only works when building with --enable-system
     (lib.enableFeature enableDocs "docs")
     (lib.enableFeature enableTools "tools")
     "--localstatedir=/var"
