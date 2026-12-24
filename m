From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xorg-server: 21.1.25 -> 26.1.0
Date: Thu, 24 Dec 2026 18:14:19 +0000
Message-ID: <606988.patch.439a32f4ddba@nixpkgs.nixlore.dev>
In-Reply-To: <606988@nixpkgs.nixlore.dev>
References: <606988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606988/commits/439a32f4ddba1f8f7330c917fa9a4f92f4477f1e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt upstream layout for video driver ABI 28. The new version removed
Secure RPC, the only user of libtirpc.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/xo/xorg-server/package.nix | 33 +++++++------------------
 pkgs/by-name/xv/xvfb/package.nix        |  1 -
 2 files changed, 9 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 2716098d017c..7ec7c8a6aab2 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -11,7 +11,6 @@
   # deps
   dbus,
   dri-pkgconfig-stub,
-  fetchpatch,
   font-util,
   libdrm,
   libepoxy,
@@ -19,7 +18,6 @@
   libGL,
   libGLU,
   libpciaccess,
-  libtirpc,
   libunwind,
   libx11,
   libxau,
@@ -40,6 +38,7 @@
   mesa-gl-headers,
   openssl,
   pixman,
+  systemdLibs,
   udev,
   xkbcomp,
   xkeyboard-config,
@@ -60,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
   # necessary, these can be moved out of lockstep in order to merge updates
   # quickly.
-  version = "21.1.25";
+  version = "26.1.0";
 
   outputs = [
     "out"
@@ -69,20 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xorg-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-atTjx7WaMJsyyS5cFc4SZxEPnhPxrHjaYjYaYo2hoOs=";
+    hash = "sha256-xnM8zJW+9XYRLI3yOtdihDUuM5/vvfYHWDdlItuDXxw=";
   };
 
-  patches = [
-    # Revert "damage: Unlink a damage from the list it was actually inserted on"
-    # Upstream broke AMD drivers see issue below.
-    # https://gitlab.freedesktop.org/xorg/xserver/-/issues/1930
-    (fetchpatch {
-      name = "revert-damage-unlink-abi-break.patch";
-      url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/a10192e7c3237a707e9bb712a566e2f14415dddd.patch";
-      hash = "sha256-vtloUZrdtQ9L56KhNy7m3praW9KmeMmwVGM+rX5EmUw=";
-    })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin/bundle_main.patch
     ./darwin/find-cpp.patch
     ./darwin/stub.patch
@@ -124,9 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libgbm
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libtirpc
-  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.bootstrap_cmds
     mesa
@@ -164,20 +150,19 @@ stdenv.mkDerivation (finalAttrs: {
 
     "-Dxcsecurity=true"
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [
+    # Meson treats systemd_notify=auto as false even when it finds libsystemd.
+    # https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/1244
+    "-Dsystemd_notify=true"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-Dglamor=false"
-    "-Dsecure-rpc=false"
     "-Dint10=false"
     "-Dpciaccess=false"
     "-Dapple-application-name=XQuartz"
     "-Dapple-applications-dir=${placeholder "out"}/Applications"
     "-Dbundle-id-prefix=org.nixos.xquartz"
     "-Dsha1=CommonCrypto"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    # fixed upstream (unreleased)
-    "-Dudev=false"
-    "-Dudev_kms=false"
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 934fade5a795..c4eec85c7b48 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dxephyr=false"
     "-Dxorg=false"
     "-Dxnest=false"
-    "-Dsecure-rpc=false"
     "-Dudev=false"
     "-Dudev_kms=false"
 
