From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] mongodb-tools: Mark as broken
Date: Thu, 05 Sep 2019 21:42:33 +0000
Message-ID: <68176.patch.e9cf19d736ab@nixpkgs.nixlore.dev>
In-Reply-To: <68176@nixpkgs.nixlore.dev>
References: <68176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68176/commits/e9cf19d736ab473dc8fdba09e7b2be19708c6b08
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with go 1.12
---
 pkgs/tools/misc/mongodb-tools/default.nix | 1 +
 pkgs/top-level/all-packages.nix           | 6 +-----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index dc7a64bdcf7e..950017835896 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -44,5 +44,6 @@ buildGoPackage rec {
     homepage = https://github.com/mongodb/mongo-tools;
     description = "Tools for the MongoDB";
     license = licenses.asl20;
+    broken = true;  # Does not build with go 1.12
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 162ada0dcf3c..0095501b6009 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2009,11 +2009,7 @@ in
 
   mongodb-compass = callPackage ../tools/misc/mongodb-compass { };
 
-  mongodb-tools = callPackage ../tools/misc/mongodb-tools {
-    # XXX: this is failing with Go 1.12. Error is related to cgo, an
-    # update to this package might fix it.
-    buildGoPackage = buildGo111Package;
-  };
+  mongodb-tools = callPackage ../tools/misc/mongodb-tools { };
 
   moosefs = callPackage ../tools/filesystems/moosefs { };
 
