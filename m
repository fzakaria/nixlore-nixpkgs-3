From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerion: 0.3.6 -> 0.3.7
Date: Sat, 26 Dec 2026 20:41:03 +0000
Message-ID: <607762.patch.c874a7b69ff4@nixpkgs.nixlore.dev>
In-Reply-To: <607762@nixpkgs.nixlore.dev>
References: <607762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607762/commits/c874a7b69ff400b01c73f7dd698d3b0ec64e6f2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerion-creds/package.nix | 6 +++---
 pkgs/by-name/ae/aerion/package.nix       | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ae/aerion-creds/package.nix b/pkgs/by-name/ae/aerion-creds/package.nix
index 7f13592654b1..19f587b7f7c7 100644
--- a/pkgs/by-name/ae/aerion-creds/package.nix
+++ b/pkgs/by-name/ae/aerion-creds/package.nix
@@ -6,7 +6,7 @@
 
 let
   # nixpkgs-update: no auto update
-  version = "0.3.6";
+  version = "0.3.7";
 
   archMap = {
     "x86_64-linux" = "x86_64";
@@ -17,8 +17,8 @@ let
       or (throw "Unsupported architecture: ${stdenv.hostPlatform.system}");
 
   shimHashes = {
-    "x86_64" = "sha256-7PLMiY2Aqx33IsdMMtZd2WLsErWLZTAYV+5TcED0pUU=";
-    "aarch64" = "sha256-kATIsB2j/kloYq9WSRcTgxKSUA0neuWtF3hlyPyxWBk=";
+    "x86_64" = "sha256-0hgl66yzcusoEArLj7rXOibVM0g6ulO/SfnzU9iL/h4=";
+    "aarch64" = "sha256-0YVRn5mKHvDVGo3q2aG92tIGcu0jvQRN1Yx1nsRztZA=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
index 31e8026a038e..fd4f376b4af3 100644
--- a/pkgs/by-name/ae/aerion/package.nix
+++ b/pkgs/by-name/ae/aerion/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "hkdb";
     repo = "aerion";
     rev = "v${version}";
-    hash = "sha256-0IErTyS47lQWBeSl05KCw1mYM/wbxphN8oImhdbraD4=";
+    hash = "sha256-AHCwQrMkIYj5GN4ErBupG06WBSc8GTTGzJD8sUVtiIw=";
   };
 
   frontend = buildNpmPackage {
@@ -30,7 +30,7 @@ let
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-wxQKRpzhDJE+vL099FowPGxaEMEi1mDIfdfwxTVWhlc=";
+    npmDepsHash = "sha256-CQjWwABtKa52GUI4QOP/ix5Kry/Yxh8W9wJml1OK2B0=";
 
     buildPhase = ''
       npm run build
@@ -49,7 +49,7 @@ buildGoModule {
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-2NxgmklHScpcF4aOLPPzuVZZ2Qhmx/7SrCGnJtJ/x54=";
+  vendorHash = "sha256-sOoI/M7h+x/jQ7T3ZXIPP2EdHkoKvtywQcdKG3wpPO0=";
 
   nativeBuildInputs = [
     pkg-config
