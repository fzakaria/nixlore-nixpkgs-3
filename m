From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: Fix eval for iphone32* examples
Date: Tue, 01 May 2018 21:39:33 +0000
Message-ID: <39837.patch.db4f96b3cb81@nixpkgs.nixlore.dev>
In-Reply-To: <39837@nixpkgs.nixlore.dev>
References: <39837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39837/commits/db4f96b3cb817d8f16ad32235f4d75e43d677ab8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops messed up 9a845de873dfcc31f360a08f1b1f786c6f649c7d slightly.
---
 lib/systems/examples.nix                         | 2 +-
 pkgs/os-specific/darwin/ios-sdk-pkgs/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index e229cccb365c..fdb120ebb5cb 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -96,7 +96,7 @@ rec {
   };
 
   iphone32 = {
-    config = "armv7-apple-ios";
+    config = "armv7a-apple-ios";
     # config = "arm-apple-darwin10";
     sdkVer = "10.2";
     useiOSPrebuilt = true;
diff --git a/pkgs/os-specific/darwin/ios-sdk-pkgs/default.nix b/pkgs/os-specific/darwin/ios-sdk-pkgs/default.nix
index 5b9f30b62c39..f336b14ee37b 100644
--- a/pkgs/os-specific/darwin/ios-sdk-pkgs/default.nix
+++ b/pkgs/os-specific/darwin/ios-sdk-pkgs/default.nix
@@ -13,7 +13,7 @@ let
 minSdkVersion = "9.0";
 
 iosPlatformArch = { parsed, ... }: {
-  "arm"     = "armv7";
+  "armv7a"  = "armv7";
   "aarch64" = "arm64";
   "x86_64"  = "x86_64";
 }.${parsed.cpu.name};
