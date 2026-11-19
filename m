From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] hyperhdr: switch from unused mbedtls to openssl
Date: Thu, 19 Nov 2026 16:44:54 +0000
Message-ID: <590520.patch.0740bc4590c8@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/0740bc4590c822be9f55235ed56115002240fcf0
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index 9a8886f3533e..b30f0fef54a8 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -9,7 +9,7 @@
   flatbuffers,
   libglvnd,
   libjpeg_turbo,
-  mbedtls,
+  openssl,
   mdns,
   pipewire,
   qt6Packages,
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPLATFORM=linux"
     (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
     (cmakeBool "USE_SYSTEM_LUNASVG_LIBS" true)
-    (cmakeBool "USE_SYSTEM_MBEDTLS_LIBS" true)
     (cmakeBool "USE_SYSTEM_MQTT_LIBS" true)
     (cmakeBool "USE_SYSTEM_NANOPB_LIBS" true)
     (cmakeBool "USE_SYSTEM_SDBUS_CPP_LIBS" true)
@@ -83,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg_turbo
     linalg
     lunasvg
-    mbedtls
+    openssl
     mdns
     nanopb
     pipewire
