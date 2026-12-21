From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darktable: 5.6.2 -> 5.8.0
Date: Mon, 21 Dec 2026 13:54:06 +0000
Message-ID: <605550.patch.581eb9eb659d@nixpkgs.nixlore.dev>
In-Reply-To: <605550@nixpkgs.nixlore.dev>
References: <605550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605550/commits/581eb9eb659d36dd029529ef99ecdcf06e58cc4f
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221135406.H-Noe47tUWrEgk9f2rsE9cDAc2Vh3oQ8dOteV8WtT48@z>

Diff: https://github.com/darktable-org/darktable/compare/release-5.6.2...release-5.8.0

Changelog: https://github.com/darktable-org/darktable/releases/tag/release-5.8.0
---
 pkgs/by-name/da/darktable/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index b40f879a5542..2f6dcdc1fabf 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   withAi ? false,
+  withWayland ? stdenv.hostPlatform.isLinux,
 
   # nativeBuildInputs
   cmake,
@@ -13,6 +14,8 @@
   perl,
   pkg-config,
   wrapGAppsHook3,
+  # Linux only
+  wayland-scanner,
 
   # buildInputs
   SDL2,
@@ -66,14 +69,14 @@ let
   pugixml-shared = pugixml.override { shared = true; };
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.6.2";
+  version = "5.8.0";
   pname = "darktable";
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${finalAttrs.version}/darktable-${finalAttrs.version}.tar.xz";
-    hash = "sha256-0tqSxnBAHTULV2Qx8h5YvuQDSOH1B4IBqKG4wnBYWDQ=";
+    hash = "sha256-nZfPPDrfJg79ccx5zqmsBmxtg5XpZ+umTM8goOMnMa8=";
   };
 
   nativeBuildInputs = [
@@ -86,6 +89,9 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     pkg-config
     wrapGAppsHook3
+  ]
+  ++ lib.optionals withWayland [
+    wayland-scanner
   ];
 
   buildInputs = [
@@ -143,6 +149,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DONT_USE_INTERNAL_LIBRAW" true)
     (lib.cmakeBool "DONT_USE_INTERNAL_LUA" true)
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.cmakeBool "USE_WAYLAND" withWayland)
+  ]
   ++ lib.optionals withAi [
     (lib.cmakeBool "USE_AI" true)
     (lib.cmakeBool "ONNXRUNTIME_OFFLINE" true)
