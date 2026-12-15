From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graalvmPackages.graalvm-ce-musl: limit platforms to x86_64-linux
Date: Tue, 15 Dec 2026 10:31:26 +0000
Message-ID: <602719.patch.ca6112ea583e@nixpkgs.nixlore.dev>
In-Reply-To: <602719@nixpkgs.nixlore.dev>
References: <602719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602719/commits/ca6112ea583e5b6cba22c52041dba9027a10c5b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e25d94db00d67fb55993bda35afae2f07a3b8dd9)
---
 pkgs/development/compilers/graalvm/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 7cc634d7995e..979f6a2ae5c8 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -13,7 +13,14 @@ lib.makeScope pkgs.newScope (
 
     graalvm-ce = self.callPackage ./community-edition/graalvm-ce { };
 
-    graalvm-ce-musl = self.callPackage ./community-edition/graalvm-ce { useMusl = true; };
+    graalvm-ce-musl =
+      (self.callPackage ./community-edition/graalvm-ce { useMusl = true; }).overrideAttrs
+        (old: {
+          meta = old.meta // {
+            # due to musl usage building outside of x86_64 is broken
+            platforms = [ "x86_64-linux" ];
+          };
+        });
 
     graaljs = self.callPackage ./community-edition/graaljs { };
 
@@ -23,9 +30,9 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
-    graalvm-oracle_25 = (self.callPackage ./graalvm-oracle { version = "25"; }).overrideAttrs (prev: {
+    graalvm-oracle_25 = (self.callPackage ./graalvm-oracle { version = "25"; }).overrideAttrs {
       autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1" ];
-    });
+    };
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
     graalvm-oracle = self.graalvm-oracle_25;
   }
