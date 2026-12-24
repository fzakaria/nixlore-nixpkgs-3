From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xorg-server: 21.1.25 -> 26.1.0
Date: Thu, 24 Dec 2026 18:14:19 +0000
Message-ID: <606988.patch.5f72738729fe@nixpkgs.nixlore.dev>
In-Reply-To: <606988@nixpkgs.nixlore.dev>
References: <606988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606988/commits/5f72738729fe2dffdb32ed5a9f580218335c7e70
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224181419.SF8IXd_0Bg8Qv7Y6LzwVn-EZvp81ntxc68riuZFsWUw@z>

Adopt upstream layout for video driver ABI 28. The new version removed
Secure RPC, the only user of libtirpc.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/xo/xorg-server/package.nix | 27 +++----------------------
 pkgs/by-name/xv/xvfb/package.nix        |  1 -
 2 files changed, 3 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 2716098d017c..2f45131f6d75 100644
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
@@ -60,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
   # necessary, these can be moved out of lockstep in order to merge updates
   # quickly.
-  version = "21.1.25";
+  version = "26.1.0";
 
   outputs = [
     "out"
@@ -69,20 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
 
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
@@ -124,9 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libgbm
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libtirpc
-  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.bootstrap_cmds
     mesa
@@ -166,18 +151,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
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
 
