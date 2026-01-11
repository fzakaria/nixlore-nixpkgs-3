From: "Alexander Ratajczak" <a4blue@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] stash: 0.32.0 -> 0.32.1
Date: Sun, 11 Jan 2026 05:17:58 +0000
Message-ID: <478929.patch.ef795a485357@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/ef795a4853573214d5a25502c3915a593d24dd85
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index c08109cc97d2..fd19ebb7ce7b 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGo126Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchPnpmDeps,
   lib,
@@ -11,22 +11,20 @@
   stdenvNoCC,
   testers,
 }:
-# Stash build currently fails for Go 1.27
-# https://github.com/stashapp/stash/issues/7342
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "stash";
-  version = "0.32.0";
-  appDate = "2026-11-02 16:51:05";
-  gitHash = "9e9ad972";
+  version = "0.32.1";
+  appDate = "2026-12-13 02:38:51";
+  gitHash = "297623e8";
 
   src = fetchFromGitHub {
     owner = "stashapp";
     repo = "stash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sRyS/ZIjBUakZQGqrjR1v2D0tk3/gIcZgXNccO/RSJ8=";
+    hash = "sha256-gbHYtV4EhZZ+UQlcKdxVFyHK8rSsXXTCpWaqx4ktzf4=";
   };
 
-  vendorHash = "sha256-1PvnJqHs3SWuInjAtrHx2lXGfw88iyqMsy12BhbgKUQ=";
+  vendorHash = "sha256-ePJv8SZm9UMn9pHYRTHqfd5CGZFZIi+tw+ZytBKvty0=";
 
   ldflags = [
     "-s"
