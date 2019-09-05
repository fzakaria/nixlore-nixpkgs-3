From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: expose pepperFlash version option
Date: Thu, 05 Sep 2019 15:47:25 +0000
Message-ID: <68148.patch.45209b1ab23e@nixpkgs.nixlore.dev>
In-Reply-To: <68148@nixpkgs.nixlore.dev>
References: <68148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68148/commits/45209b1ab23efe58c760a57c9db138a2c9c09da9
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 +++-
 pkgs/applications/networking/browsers/chromium/plugins.nix | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3178e2595fc5..76f2c77df2b2 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -10,6 +10,8 @@
 , gnomeKeyringSupport ? false
 , proprietaryCodecs ? true
 , enablePepperFlash ? false
+, pepperFlashVersion ? "32.0.0.238"
+, pepperFlashSHA ? "0jqx68lfqjpy6wbxdi0giclvh9mc9rha92hqdj1nx42v95k3gc65"
 , enableWideVine ? false
 , useVaapi ? false # test video on radeon, before enabling this
 , cupsSupport ? true
@@ -41,7 +43,7 @@ in let
     browser = callPackage ./browser.nix { inherit channel; };
 
     plugins = callPackage ./plugins.nix {
-      inherit enablePepperFlash enableWideVine;
+      inherit enablePepperFlash enableWideVine pepperFlashVersion;
     };
   };
 
diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index a0ea67133c6f..e8a8c08e4775 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -6,6 +6,8 @@
 , fetchzip
 , patchelfUnstable
 , enablePepperFlash ? false
+, pepperFlashVersion ? "32.0.0.238"
+, pepperFlashSHA ? "0jqx68lfqjpy6wbxdi0giclvh9mc9rha92hqdj1nx42v95k3gc65"
 , enableWideVine ? false
 
 , upstream-info
@@ -100,11 +102,11 @@ let
 
   flash = stdenv.mkDerivation rec {
     pname = "flashplayer-ppapi";
-    version = "32.0.0.238";
+    version = pepperFlashVersion;
 
     src = fetchzip {
       url = "https://fpdownload.adobe.com/pub/flashplayer/pdc/${version}/flash_player_ppapi_linux.x86_64.tar.gz";
-      sha256 = "0jqx68lfqjpy6wbxdi0giclvh9mc9rha92hqdj1nx42v95k3gc65";
+      sha256 = pepperFlashSHA;
       stripRoot = false;
     };
 
