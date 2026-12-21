From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.38.0 -> 1.39.0
Date: Mon, 21 Dec 2026 20:46:06 +0000
Message-ID: <605704.patch.50c0ba13007d@nixpkgs.nixlore.dev>
In-Reply-To: <605704@nixpkgs.nixlore.dev>
References: <605704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605704/commits/50c0ba13007d304a1bf538a1ecc8fb1aa16c3eec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21edf65665c4f14184b1228d74a12edc94fe61b0)
---
 pkgs/by-name/qu/qui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index bce1c30a627e..98727a271f0b 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -14,12 +14,12 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
-  version = "1.38.0";
+  version = "1.39.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3ZhBtjl9aUIp1L3bMff7AvDU/TlA0KVoRDW191cbj4=";
+    hash = "sha256-32/OOLeD8y/Qc42OSbwhD/Et1t7vWJzUJ3Y77YEezpk=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
         ;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-ekxcX3caeaw3d6U7XyLnfiJCUbmVG/+4XDo0d4PMV7M=";
+      hash = "sha256-8cJSVX/9PISOxoPgWChzj8vm/NSzbBsTZEc7t//Ue7g=";
     };
 
     postBuild = ''
@@ -55,7 +55,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-06AKYsrCVOaiRNrwXxeaTAf2+cfBR7xBcurZzjfIhpo=";
+  vendorHash = "sha256-K7JiV/R0RENiT7wcMLF5QiLUdGd1RxmYkfnOy9zcXJk=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
