From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apery: unbreak src
Date: Wed, 16 Dec 2026 19:27:20 +0000
Message-ID: <603374.patch.554a213248a5@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/554a213248a5f5abe85d00be7150e16a3e6a3a56
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apery/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 0a6ea700290e..5b0d8be1011b 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchzip,
   unstableGitUpdater,
 }:
 
@@ -15,9 +16,9 @@ rustPlatform.buildRustPackage {
     # https://github.com/HiraokaTakuya/apery/blob/d14471fc879062bfabbd181eaa91e90c7cc28a71/Readme.txt#L3-L4
     repo = "apery_rust";
     rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
-    hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
-    # The submodule includes evaluation files for the installCheckPhase
-    fetchSubmodules = true;
+    hash = "sha256-r1+Pjy0RtmdO6SV0gJAMCZF3tN4I9mRcgHfWyN0KWgk=";
+    # The bitbucket.org submodule returns HTTP 410 and is only used for installCheckPhase
+    fetchSubmodules = false;
   };
 
   cargoHash = "sha256-xaQ83WKXKSAFRSKzaTFnM2lklGLCJG+i7wa8a+KNR/I=";
@@ -27,6 +28,18 @@ rustPlatform.buildRustPackage {
   ];
 
   doInstallCheck = true;
+  preInstallCheck =
+    let
+      # This release bundles eval file version 20190617, the same one used in development version
+      lastRelease = fetchzip {
+        url = "https://github.com/HiraokaTakuya/apery_rust/releases/download/v2.0.0/apery_2.0.0.zip";
+        hash = "sha256-qqlKnQYE5c1LIQE6AP1ONSUjWbPzbAQFpmAscPyo6FE=";
+      };
+    in
+    ''
+      rm -rf ./eval
+      ln -s "${lastRelease}/eval" ./
+    '';
   installCheckPhase = ''
     runHook preInstallCheck
 
