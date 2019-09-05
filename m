From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] mirrorbits: Mark as broken
Date: Thu, 05 Sep 2019 21:42:32 +0000
Message-ID: <68176.patch.f15abc50e947@nixpkgs.nixlore.dev>
In-Reply-To: <68176@nixpkgs.nixlore.dev>
References: <68176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68176/commits/f15abc50e947d3beed9496dc655cd7859cbc8f58
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with go 1.12
---
 pkgs/servers/mirrorbits/default.nix | 1 +
 pkgs/top-level/all-packages.nix     | 6 +-----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/mirrorbits/default.nix b/pkgs/servers/mirrorbits/default.nix
index 48817f76bdae..dc766ab7d5d5 100644
--- a/pkgs/servers/mirrorbits/default.nix
+++ b/pkgs/servers/mirrorbits/default.nix
@@ -44,5 +44,6 @@ buildGoPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fpletz ];
     platforms = lib.platforms.unix;
+    broken = true;  # Does not build with go 1.12
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edc9f6f84c33..162ada0dcf3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4826,11 +4826,7 @@ in
 
   miredo = callPackage ../tools/networking/miredo { };
 
-  mirrorbits = callPackage ../servers/mirrorbits {
-    # XXX: this is failing with Go 1.12. Error is related to cgo, an
-    # update to this package might fix it.
-    buildGoPackage = buildGo111Package;
-  };
+  mirrorbits = callPackage ../servers/mirrorbits { };
 
   mitmproxy = callPackage ../tools/networking/mitmproxy { };
 
