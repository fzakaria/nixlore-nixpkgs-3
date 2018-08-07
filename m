From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] darwin-frameworks: expose more of Accelerate
Date: Tue, 07 Aug 2018 14:40:59 +0000
Message-ID: <44616.patch.895c07307628@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616/commits/895c073076284c1e9e0afda8189c4260fa0798ab
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the sub-frameworks are not reacheable without that extension
---
 pkgs/os-specific/darwin/apple-sdk/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
index c23a2148143a..a92a9a62989c 100644
--- a/pkgs/os-specific/darwin/apple-sdk/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/default.nix
@@ -201,6 +201,13 @@ in rec {
   };
 
   overrides = super: {
+    Accelerate = stdenv.lib.overrideDerivation super.Accelerate (drv: {
+      __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
+        "/System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vImage.framework"
+        "/System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework"
+      ];
+    });
+
     AppKit = stdenv.lib.overrideDerivation super.AppKit (drv: {
       __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
         "/System/Library/PrivateFrameworks/"
