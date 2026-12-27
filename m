From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] beekeeper-studio: clean up Linux dependencies
Date: Sun, 27 Dec 2026 22:14:40 +0000
Message-ID: <608241.patch.48ddc428ed38@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/48ddc428ed38ca74ad242befc88bc15c59492340
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 1fcb4a33839a..4a2e80bfb406 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -7,8 +7,6 @@
   autoPatchelfHook,
   makeWrapper,
   runtimeShell,
-  glibc,
-  gcc,
   glib,
   gtk3,
   pango,
@@ -16,8 +14,6 @@
   dbus,
   at-spi2-atk,
   cups,
-  libdrm,
-  gdk-pixbuf,
   musl,
   nss,
   nspr,
@@ -83,9 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxcb
     libxkbcommon
-    glibc
-    gcc
-    libGL
+    systemdLibs
     glib
     gtk3
     pango
@@ -93,8 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     at-spi2-atk
     cups
-    libdrm
-    gdk-pixbuf
     musl
     nss
     nspr
@@ -106,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     unixodbc
   ];
 
-  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (lib.getLib systemdLibs);
+  runtimeDependencies = lib.optional stdenv.hostPlatform.isLinux (lib.getLib libGL);
 
   installPhase = ''
     runHook preInstall
@@ -141,14 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
   dontFixup = stdenv.hostPlatform.isDarwin;
 
   preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-needed libGL.so.1 \
-      --add-needed libEGL.so.1 \
-      --add-rpath ${
-        lib.makeLibraryPath [
-          libGL
-        ]
-      } $out/opt/beekeeper-studio/beekeeper-studio-bin
-
     # Link the libraries that the Kerberos addon loads with dlopen.
     patchelf --add-needed libgssapi_krb5.so.2 --add-needed libcom_err.so.2 \
       $out/opt/beekeeper-studio/resources/app.asar.unpacked/node_modules/kerberos/build/Release/kerberos.node
