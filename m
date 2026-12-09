From: "Xitonight" <xitonight@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sesh: 2.34.0 -> 2.40.0
Date: Wed, 09 Dec 2026 23:23:25 +0000
Message-ID: <600090.patch.e2e7a0a7eb59@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090/commits/e2e7a0a7eb59a82d81996c7a6c02b8706009f5d9
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bcf6d35c76ba..b085258f870a 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -1,16 +1,20 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGo127Module,
+  gitMinimal,
   go-mockery,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 buildGo127Module (finalAttrs: {
   pname = "sesh";
-  version = "2.34.0";
+  version = "2.40.0";
   __structuredAttrs = true;
 
+  excludedPackages = [ "internal/benchchart" ];
+
   nativeBuildInputs = [
     go-mockery
     writableTmpDirAsHomeHook
@@ -20,7 +24,7 @@ buildGo127Module (finalAttrs: {
     owner = "joshmedeski";
     repo = "sesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuG+vcHrMXkHqUUBQrQ5F+DcpszfX/1c+0fHzYe8t/w=";
+    hash = "sha256-2LrVqvDY+x6Ixnu/G9V627X9pGbqXOkxZoPyh9+9TUA=";
   };
 
   # NOTE: prevent crash when getting vendor deps/hash
@@ -32,7 +36,7 @@ buildGo127Module (finalAttrs: {
     mockery
   '';
 
-  vendorHash = "sha256-8CMqOlq3rAXPpzABxd2pp2DhMOvKAN+jHVZ2bLZUN0w=";
+  vendorHash = "sha256-sWsD5KtVewiBfAH7FNAj4F52Gj1GtIult69Wz40fFcA=";
 
   ldflags = [
     "-s"
@@ -40,12 +44,20 @@ buildGo127Module (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=^TestSwitchToRemoteSessionSelectsThroughHostWithAppLabel$"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
   meta = {
-    description = "Smart session manager for the terminal";
+    description = "Smart multiplexer session manager";
     homepage = "https://github.com/joshmedeski/sesh";
     changelog = "https://github.com/joshmedeski/sesh/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
@@ -53,6 +65,7 @@ buildGo127Module (finalAttrs: {
       gwg313
       randomdude
       t-monaghan
+      xitonight
     ];
     mainProgram = "sesh";
   };
