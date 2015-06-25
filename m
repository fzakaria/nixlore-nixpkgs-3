From: "Brian Gebala" <brian@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] Renamed NodeJS package.
Date: Thu, 25 Jun 2015 03:50:46 +0000
Message-ID: <8495.patch.f346378a2b18@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/f346378a2b184fc3f8456041809613cb805006c5
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 711ad91c1cdd..db0d9edb262a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -243,11 +243,6 @@ let
     else
       stdenv);
 
-  ### AI2
-
-  ai2NodeJs = callPackage ../ai2/nodejs {};
-
-
   ### BUILD SUPPORT
 
   attrSetToDir = arg: import ../build-support/upstream-updater/attrset-to-dir.nix {
@@ -13014,4 +13009,9 @@ let
 
   hbase = callPackage ../servers/hbase {};
 
+
+  ### Custom packages.
+
+  nodejs12 = callPackage ../ai2/nodejs {};
+
 }; in self; in pkgs
