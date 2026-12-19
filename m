From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bunny: 0.21.1 -> 0.25.0
Date: Sat, 19 Dec 2026 15:56:34 +0000
Message-ID: <604713.patch.f86ad864dbe8@nixpkgs.nixlore.dev>
In-Reply-To: <604713@nixpkgs.nixlore.dev>
References: <604713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604713/commits/f86ad864dbe82e148b0a2ac330726f9f6566cccf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bunny/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/bunny/package.nix b/pkgs/by-name/bu/bunny/package.nix
index 6c51f0de7ee3..8155b6399c34 100644
--- a/pkgs/by-name/bu/bunny/package.nix
+++ b/pkgs/by-name/bu/bunny/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bunny";
-  version = "0.21.1";
+  version = "0.25.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BunnyWay";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+AvtyONO8/TDDzSUHfBxIDj+vanP0FNsRBp+2tvUdII=";
+    hash = "sha256-RyiIm4s9qI4v3qxbHV705v24X9wunaoHbVZhh0L5Xls=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -54,9 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHash =
       {
-        x86_64-linux = "sha256-KvLlAVwL1tvt0vsW7QIaZKDmUkw3ejbo3zN9qmT6ou8=";
-        aarch64-linux = "sha256-ojB0CwU1vyuewNXeC+g9y8O90EjeAFfnbfhRcSskSsE=";
-        aarch64-darwin = "sha256-p8zVVP2AFpCU0xzxEzixCsKPDddMaqTeoW0yTG2iWw8=";
+        x86_64-linux = "sha256-Vrflcb0rRN3NlvAj5PwZnWoso0afyqGBQOzL4ysR75w=";
+        aarch64-linux = "sha256-uQtbq6Gx6BfQpuBumA0MGLJ7xoKrJ7edqLjxtoVCKbs=";
+        aarch64-darwin = "sha256-NjmTR+Y0HkrtinWBXrkgOrMpn8JvStlHLmoZP6cXjAQ=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
 
@@ -103,5 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
       asleepyskye
     ];
     mainProgram = "bunny";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
   };
 })
