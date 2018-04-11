From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: build with gcc7
Date: Wed, 11 Apr 2018 18:47:44 +0000
Message-ID: <38799.patch.152a6d0c02b7@nixpkgs.nixlore.dev>
In-Reply-To: <38799@nixpkgs.nixlore.dev>
References: <38799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38799/commits/152a6d0c02b777c1ade54ba8e270ff8bdfd577d0
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/37314
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                            | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 911b55b115f9..8ec2f0dd8054 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -19,6 +19,8 @@ let
   callPackage = newScope chromium;
 
   chromium = {
+    inherit stdenv;
+
     upstream-info = (callPackage ./update.nix {}).getChannel channel;
 
     mkChromiumDerivation = callPackage ./common.nix {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8b2b83ddb43..2a0dcd4b904f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13886,6 +13886,7 @@ with pkgs;
     enablePepperFlash = config.chromium.enablePepperFlash or false;
     enableWideVine = config.chromium.enableWideVine or false;
     gnome = gnome2;
+    stdenv = overrideCC stdenv gcc7;
   };
 
   chronos = callPackage ../applications/networking/cluster/chronos { };
