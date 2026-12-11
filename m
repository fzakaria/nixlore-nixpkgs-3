From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graalvmPackages.graalvm-ce-musl: limit platforms to x86_64-linux
Date: Fri, 11 Dec 2026 04:09:36 +0000
Message-ID: <600616.patch.d4d5c80d45e9@nixpkgs.nixlore.dev>
In-Reply-To: <600616@nixpkgs.nixlore.dev>
References: <600616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600616/commits/d4d5c80d45e9e7400ff11dab1d2ead4616419cc2
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 7cc634d7995e..28f8a7b985fd 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -13,7 +13,12 @@ lib.makeScope pkgs.newScope (
 
     graalvm-ce = self.callPackage ./community-edition/graalvm-ce { };
 
-    graalvm-ce-musl = self.callPackage ./community-edition/graalvm-ce { useMusl = true; };
+    graalvm-ce-musl = (self.callPackage ./community-edition/graalvm-ce { useMusl = true; }).overrideAttrs (old: {
+      meta = old.meta // {
+        # due to musl usage building outside of x86_64 is broken
+        platforms = [ "x86_64-linux" ];
+      };
+    });
 
     graaljs = self.callPackage ./community-edition/graaljs { };
 
@@ -23,9 +28,9 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-    graalvm-oracle_25 = (self.callPackage ./graalvm-oracle { version = "25"; }).overrideAttrs (prev: {
+    graalvm-oracle_25 = (self.callPackage ./graalvm-oracle { version = "25"; }).overrideAttrs {
       autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1" ];
-    });
+    };
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
     graalvm-oracle = self.graalvm-oracle_25;
   }
