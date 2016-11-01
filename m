From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] db47: remove outdated version
Date: Tue, 01 Nov 2016 03:31:02 +0000
Message-ID: <20046.patch.50874525d1d2@nixpkgs.nixlore.dev>
In-Reply-To: <20046@nixpkgs.nixlore.dev>
References: <20046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20046/commits/50874525d1d252138ae8df9290cba128bbd70218
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-4.7.nix | 8 --------
 pkgs/top-level/all-packages.nix          | 5 ++---
 2 files changed, 2 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/development/libraries/db/db-4.7.nix

diff --git a/pkgs/development/libraries/db/db-4.7.nix b/pkgs/development/libraries/db/db-4.7.nix
deleted file mode 100644
index 6016d112d517..000000000000
--- a/pkgs/development/libraries/db/db-4.7.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ stdenv, fetchurl, ... } @ args:
-
-import ./generic.nix (args // rec {
-  version = "4.7.25";
-  sha256 = "0gi667v9cw22c03hddd6xd6374l0pczsd56b7pba25c9sdnxjkzi";
-  branch = "4.7";
-  drvArgs = { hardeningDisable = [ "format" ]; };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b84d70e7889f..ebe8acbe9e84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5517,7 +5517,7 @@ in
   python3Packages = python35Packages;
 
   python26 = callPackage ../development/interpreters/python/cpython/2.6 {
-    db = db47;
+    db = db4;
     self = python26;
   };
   python27 = callPackage ../development/interpreters/python/cpython/2.7 {
@@ -6498,7 +6498,7 @@ in
 
   aprutil = callPackage ../development/libraries/apr-util {
     bdbSupport = true;
-    db = if stdenv.isFreeBSD then db47 else db;
+    db = if stdenv.isFreeBSD then db4 else db;
     # XXX: only the db_185 interface was available through
     #      apr with db58 on freebsd (nov 2015), for unknown reasons
   };
@@ -6712,7 +6712,6 @@ in
   # bsd-like license
   db = db5;
   db4 = db48;
-  db47 = callPackage ../development/libraries/db/db-4.7.nix { };
   db48 = callPackage ../development/libraries/db/db-4.8.nix { };
   db5 = db53;
   db53 = callPackage ../development/libraries/db/db-5.3.nix { };
