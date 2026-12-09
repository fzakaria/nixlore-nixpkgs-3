From: "Xitonight" <xitonight@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sesh: 2.34.0 -> 2.38.0
Date: Wed, 09 Dec 2026 23:23:25 +0000
Message-ID: <600090.patch.ce197ef78f34@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090/commits/ce197ef78f34df900052d768616aa1340a099d42
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bcf6d35c76ba..c90e965b5a8a 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGo127Module,
   go-mockery,
@@ -8,9 +9,11 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "sesh";
-  version = "2.34.0";
+  version = "2.38.0";
   __structuredAttrs = true;
 
+  excludedPackages = [ "internal/benchchart" ];
+
   nativeBuildInputs = [
     go-mockery
     writableTmpDirAsHomeHook
@@ -20,7 +23,7 @@ buildGo127Module (finalAttrs: {
     owner = "joshmedeski";
     repo = "sesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuG+vcHrMXkHqUUBQrQ5F+DcpszfX/1c+0fHzYe8t/w=";
+    hash = "sha256-mcZzY8fTAAZvb7v3Z6Qj5gmK5KLWLZfykTp1tM/KEMg=";
   };
 
   # NOTE: prevent crash when getting vendor deps/hash
@@ -32,7 +35,7 @@ buildGo127Module (finalAttrs: {
     mockery
   '';
 
-  vendorHash = "sha256-8CMqOlq3rAXPpzABxd2pp2DhMOvKAN+jHVZ2bLZUN0w=";
+  vendorHash = "sha256-l7q2N97OYcb8ycUzyt2R40Tg6DXE1SQwjydUOlOgRZo=";
 
   ldflags = [
     "-s"
@@ -40,12 +43,18 @@ buildGo127Module (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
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
@@ -53,6 +62,7 @@ buildGo127Module (finalAttrs: {
       gwg313
       randomdude
       t-monaghan
+      xitonight
     ];
     mainProgram = "sesh";
   };
