From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: exclude all makeScope attributes from splicedPackagesWithXorg
Date: Wed, 11 Sep 2019 22:50:05 +0000
Message-ID: <68525.patch.6e31379217b9@nixpkgs.nixlore.dev>
In-Reply-To: <68525@nixpkgs.nixlore.dev>
References: <68525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68525/commits/6e31379217b90cc911d4c53306b351f5c67344ec
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of attributes passed to builtins.removeAttrs is missing
overrideScope'. Using the packages makeScope attribute to isolate the
scope's packages is robust against further additions to makeScope.
---
 pkgs/top-level/splice.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index a093442d3698..edcce3fc0cd1 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -113,9 +113,7 @@ let
     inherit (pkgs.stdenv) buildPlatform targetPlatform hostPlatform;
   };
 
-  splicedPackagesWithXorg = splicedPackages // builtins.removeAttrs splicedPackages.xorg [
-    "callPackage" "newScope" "overrideScope" "packages"
-  ];
+  splicedPackagesWithXorg = splicedPackages // splicedPackages.xorg.packages splicedPackages.xorg;
 
 in
 
