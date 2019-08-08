From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android: add missing arguments to `emulateApp` function
Date: Thu, 08 Aug 2019 10:55:22 +0000
Message-ID: <66319.patch.ea3b5878b6a1@nixpkgs.nixlore.dev>
In-Reply-To: <66319@nixpkgs.nixlore.dev>
References: <66319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66319/commits/ea3b5878b6a1822d55907760e115fccc5111eb58
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/emulate-app.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
index fa9a56fadbad..1a0ef625d0b3 100644
--- a/pkgs/development/mobile/androidenv/emulate-app.nix
+++ b/pkgs/development/mobile/androidenv/emulate-app.nix
@@ -1,6 +1,12 @@
 { composeAndroidPackages, stdenv, lib }:
 { name, app ? null
-, platformVersion ? "16", abiVersion ? "armeabi-v7a", systemImageType ? "default"
+, platformVersion ? "16"
+, abiVersion ? "armeabi-v7a"
+, systemImageType ? "default"
+, useGoogleAPIs ? false
+, includeExtras ? []
+, platformToolsVersion ? "28.0.1"
+, emulatorVersion ? "28.0.14"
 , enableGPU ? false, extraAVDFiles ? []
 , package ? null, activity ? null
 , avdHomeDir ? null, sdkExtraArgs ? {}
@@ -8,6 +14,7 @@
 
 let
   sdkArgs = {
+    inherit useGoogleAPIs includeExtras platformToolsVersion emulatorVersion;
     platformVersions = [ platformVersion ];
     includeEmulator = true;
     includeSystemImages = true;
