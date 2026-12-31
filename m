From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/74] rpcs3: use upstream udev rules
Date: Thu, 31 Dec 2026 04:00:15 +0000
Message-ID: <609704.patch.17bab1b71e5f@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/17bab1b71e5f0a8d31f7dfd9c1305a9c37839511
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/rp/rpcs3/99-ds3-controllers.rules     |  5 -----
 pkgs/by-name/rp/rpcs3/99-ds4-controllers.rules     | 14 --------------
 .../rp/rpcs3/99-dualsense-controllers.rules        |  5 -----
 pkgs/by-name/rp/rpcs3/package.nix                  |  8 +-------
 4 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/rp/rpcs3/99-ds3-controllers.rules
 delete mode 100644 pkgs/by-name/rp/rpcs3/99-ds4-controllers.rules
 delete mode 100644 pkgs/by-name/rp/rpcs3/99-dualsense-controllers.rules

diff --git a/pkgs/by-name/rp/rpcs3/99-ds3-controllers.rules b/pkgs/by-name/rp/rpcs3/99-ds3-controllers.rules
deleted file mode 100644
index a4f32124d970..000000000000
--- a/pkgs/by-name/rp/rpcs3/99-ds3-controllers.rules
+++ /dev/null
@@ -1,5 +0,0 @@
-# DualShock 3 over USB
-KERNEL=="hidraw", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0268", MODE="0666"
-
-# DualShock 3 over Bluetooth
-KERNEL=="hidraw*", KERNELS=="*054C:0268*", MODE="0666"
diff --git a/pkgs/by-name/rp/rpcs3/99-ds4-controllers.rules b/pkgs/by-name/rp/rpcs3/99-ds4-controllers.rules
deleted file mode 100644
index 6061debfbff8..000000000000
--- a/pkgs/by-name/rp/rpcs3/99-ds4-controllers.rules
+++ /dev/null
@@ -1,14 +0,0 @@
-# DualShock 4 over USB
-KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="05c4", MODE="0666"
-
-# DualShock 4 Wireless Adapter over USB
-KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0ba0", MODE="0666"
-
-# DualShock 4 Slim over USB
-KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="09cc", MODE="0666"
-
-# DualShock 4 over Bluetooth
-KERNEL=="hidraw*", KERNELS=="*054C:05C4*", MODE="0666"
-
-# DualShock 4 Slim over Bluetooth
-KERNEL=="hidraw*", KERNELS=="*054C:09CC*", MODE="0666"
diff --git a/pkgs/by-name/rp/rpcs3/99-dualsense-controllers.rules b/pkgs/by-name/rp/rpcs3/99-dualsense-controllers.rules
deleted file mode 100644
index fb3ed3eec3f5..000000000000
--- a/pkgs/by-name/rp/rpcs3/99-dualsense-controllers.rules
+++ /dev/null
@@ -1,5 +0,0 @@
-# PS5 DualSense controller over USB hidraw
-KERNEL=="hidraw*", ATTRS{idVendor}=="054c", ATTRS{idProduct}=="0ce6", MODE="0660", TAG+="uaccess"
-
-# PS5 DualSense controller over bluetooth hidraw
-KERNEL=="hidraw*", KERNELS=="*054C:0CE6*", MODE="0660", TAG+="uaccess"
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 417d4dc793d3..5147c52833a7 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -106,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_NATIVE_INSTRUCTIONS" false)
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
     (lib.cmakeBool "USE_FAUDIO" faudioSupport)
+    (lib.cmakeBool "BUNDLE_UDEV_RULES" true)
   ];
 
   dontWrapGApps = true;
@@ -158,13 +159,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  postInstall = ''
-    # Taken from https://wiki.rpcs3.net/index.php?title=Help:Controller_Configuration
-    install -D ${./99-ds3-controllers.rules} $out/etc/udev/rules.d/99-ds3-controllers.rules
-    install -D ${./99-ds4-controllers.rules} $out/etc/udev/rules.d/99-ds4-controllers.rules
-    install -D ${./99-dualsense-controllers.rules} $out/etc/udev/rules.d/99-dualsense-controllers.rules
-  '';
-
   meta = {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
