From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux-headers: Temporarily avoid mass rebuild
Date: Wed, 24 Oct 2018 03:30:05 +0000
Message-ID: <48931.patch.87dc3df4337a@nixpkgs.nixlore.dev>
In-Reply-To: <48931@nixpkgs.nixlore.dev>
References: <48931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48931/commits/87dc3df4337a69ba640548f47e8e30a6b80bd551
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only needed for 18.09, not master
---
 pkgs/os-specific/linux/kernel-headers/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 3f0b8e9b3593..55a6f7e28cd1 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -24,9 +24,11 @@ let
 
     extraIncludeDirs = lib.optional stdenvNoCC.hostPlatform.isPowerPC ["ppc"];
 
-    # "patches" array defaults to 'null' to avoid changing hash
-    # and causing mass rebuild
-    inherit patches;
+    # TODO no null hack next mass rebuild
+    patches =
+      if patches == [] && stdenvNoCC.hostPlatform == stdenvNoCC.buildPlatform
+      then null
+      else patches;
 
     # TODO avoid native hack next rebuild
     makeFlags = if stdenvNoCC.hostPlatform == stdenvNoCC.buildPlatform then null else [
