From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vulkan-tools: fix vkcubepp hanging on Wayland
Date: Mon, 21 Dec 2026 12:26:28 +0000
Message-ID: <605492.patch.4529dae7a46a@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/4529dae7a46a664b39c60e5f82f4be7220e3266e
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream's fix, which was merged after the packaged release.
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 1a5f290fe10a..1cee2f471780 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   libffi,
@@ -37,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./wayland-scanner-find-program.patch
     # https://github.com/KhronosGroup/Vulkan-Tools/pull/1305
     ./wayland-xml-from-scanner.patch
+    # https://github.com/KhronosGroup/Vulkan-Tools/pull/1299
+    (fetchpatch2 {
+      url = "https://github.com/KhronosGroup/Vulkan-Tools/commit/c99ac905add9979254147c0e6a668aa307459729.patch?full_index=1";
+      hash = "sha256-azckbOtDXVtyNaGss49WKT1QaZUeIerVVjKMGTYdyzY=";
+    })
   ];
 
   nativeBuildInputs = [
