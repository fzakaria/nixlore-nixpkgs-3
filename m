From: "Xitonight" <xitonight@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sesh: 2.34.0 -> 2.37.0
Date: Wed, 09 Dec 2026 23:23:25 +0000
Message-ID: <600090.patch.d2664bf502d8@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090/commits/d2664bf502d8b355120f24d5ff85a0d5d4190782
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bcf6d35c76ba..36d35a7f1b36 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "sesh";
-  version = "2.34.0";
+  version = "2.37.0";
   __structuredAttrs = true;
 
   nativeBuildInputs = [
@@ -20,7 +20,7 @@ buildGo127Module (finalAttrs: {
     owner = "joshmedeski";
     repo = "sesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuG+vcHrMXkHqUUBQrQ5F+DcpszfX/1c+0fHzYe8t/w=";
+    hash = "sha256-9nG2/pYILDYhN4Fuu0gifHsNi4xqM1jqc97U9erSYBs=";
   };
 
   # NOTE: prevent crash when getting vendor deps/hash
@@ -32,7 +32,7 @@ buildGo127Module (finalAttrs: {
     mockery
   '';
 
-  vendorHash = "sha256-8CMqOlq3rAXPpzABxd2pp2DhMOvKAN+jHVZ2bLZUN0w=";
+  vendorHash = "sha256-l7q2N97OYcb8ycUzyt2R40Tg6DXE1SQwjydUOlOgRZo=";
 
   ldflags = [
     "-s"
@@ -45,7 +45,7 @@ buildGo127Module (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Smart session manager for the terminal";
+    description = "Smart multiplexer session manager";
     homepage = "https://github.com/joshmedeski/sesh";
     changelog = "https://github.com/joshmedeski/sesh/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
@@ -53,6 +53,7 @@ buildGo127Module (finalAttrs: {
       gwg313
       randomdude
       t-monaghan
+      xitonight
     ];
     mainProgram = "sesh";
   };
