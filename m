From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Revert "darwin-frameworks: expose more of Accelerate"
Date: Tue, 07 Aug 2018 14:41:03 +0000
Message-ID: <44616.patch.c188825b37cf@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616/commits/c188825b37cfb5fabe26cc313aefa998c6ad9013
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 895c073076284c1e9e0afda8189c4260fa0798ab.
---
 pkgs/os-specific/darwin/apple-sdk/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index a92a9a62989c..c23a2148143a 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -201,13 +201,6 @@ in rec {
   };
 
   overrides = super: {
-    Accelerate = stdenv.lib.overrideDerivation super.Accelerate (drv: {
-      __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
-        "/System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vImage.framework"
-        "/System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework"
-      ];
-    });
-
     AppKit = stdenv.lib.overrideDerivation super.AppKit (drv: {
       __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
         "/System/Library/PrivateFrameworks/"
