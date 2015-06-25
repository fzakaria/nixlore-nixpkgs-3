From: "Brian Gebala" <brian@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] Inline swizzle of NodeJs.
Date: Thu, 25 Jun 2015 03:50:49 +0000
Message-ID: <8495.patch.0a70602437da@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/0a70602437da7ccb23fef7fe783eea6f16921f26
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db0d9edb262a..f68df2bd63bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1609,7 +1609,8 @@ let
 
   ninka = callPackage ../development/tools/misc/ninka { };
 
-  nodejs = callPackage ../development/web/nodejs { };
+  #nodejs = callPackage ../development/web/nodejs { };
+
   nodejs-unstable = callPackage ../development/web/nodejs { unstableVersion = true; };
 
   nodePackages = callPackage ./node-packages.nix {
@@ -13011,7 +13012,6 @@ let
 
 
   ### Custom packages.
-
-  nodejs12 = callPackage ../ai2/nodejs {};
+  nodejs = callPackage ../ai2/nodejs {};
 
 }; in self; in pkgs
