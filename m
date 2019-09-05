From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] skydive: Mark as broken
Date: Thu, 05 Sep 2019 21:42:31 +0000
Message-ID: <68176.patch.aec30a241d1a@nixpkgs.nixlore.dev>
In-Reply-To: <68176@nixpkgs.nixlore.dev>
References: <68176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68176/commits/aec30a241d1a7895d3cdc41310b286442a815094
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with go 1.12
---
 pkgs/tools/networking/skydive/default.nix | 1 +
 pkgs/top-level/all-packages.nix           | 6 +-----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/skydive/default.nix b/pkgs/tools/networking/skydive/default.nix
index 722deaff655c..f776622c631b 100644
--- a/pkgs/tools/networking/skydive/default.nix
+++ b/pkgs/tools/networking/skydive/default.nix
@@ -41,5 +41,6 @@ buildGoPackage rec {
     license = lib.licenses.asl20;
     platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.lewo ];
+    broken = true;  # Does not build with supported go 1.12 or newer
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 307c69b23965..edc9f6f84c33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13583,11 +13583,7 @@ in
     sdnotify-wrapper = callPackage ../os-specific/linux/sdnotify-wrapper { };
   };
 
-  skydive = callPackage ../tools/networking/skydive {
-    # XXX: this is failing with Go 1.12. Error is related to cgo, an
-    # update to this package might fix it.
-    buildGoPackage = buildGo111Package;
-  };
+  skydive = callPackage ../tools/networking/skydive { };
 
   slang = callPackage ../development/libraries/slang { };
 
