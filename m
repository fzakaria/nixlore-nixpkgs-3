From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.54.0 -> 1.55.0
Date: Thu, 24 Dec 2026 05:52:25 +0000
Message-ID: <606789.patch.fc8d624d8faa@nixpkgs.nixlore.dev>
In-Reply-To: <606789@nixpkgs.nixlore.dev>
References: <606789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606789/commits/fc8d624d8faa988f9ec6d3e4035c57fb4cb0a5ec
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index c143da7bfb27..75728f18d947 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.54.0";
+  version = "1.55.0";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-o063vOyThWTKXTwYLjthhxnavovx8HeOYbt0BFwLWy4=";
-      aarch64-darwin = "sha256-IOlpjz55/PwXyg/3XxjoFqjmGWC2qklSBGPUd8dIcZ8=";
+      x86_64-linux = "sha256-AdcYVJNaD3z2fLwqYzloh6HrN5851NXVyJL8pM9rdBI=";
+      aarch64-darwin = "sha256-X/s6Wt2XFP2Mo46qdU9sEpAH2H/KbwCnW6QTfg4O6p8=";
     };
   };
 
@@ -193,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.sspl;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "mongodb-compass";
+    mainDarwinApp = appName;
     maintainers = with lib.maintainers; [
       friedow
       iamanaws
