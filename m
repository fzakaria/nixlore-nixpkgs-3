From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] all-packages.nix: remove llvm7 overrides, this is now the default
Date: Mon, 29 Oct 2018 15:18:25 +0000
Message-ID: <49402.patch.8a882c57b9bf@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402/commits/8a882c57b9bfe62bf97c6195789633a0aab552b1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c759d77045d..6cbc08cec270 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8309,9 +8309,7 @@ with pkgs;
 
   cpplint = callPackage ../development/tools/analysis/cpplint { };
 
-  cquery = callPackage ../development/tools/misc/cquery {
-    llvmPackages = llvmPackages_7;
-  };
+  cquery = callPackage ../development/tools/misc/cquery { };
 
   creduce = callPackage ../development/tools/misc/creduce {
     inherit (perlPackages) perl
@@ -12835,9 +12833,7 @@ with pkgs;
 
   zmqpp = callPackage ../development/libraries/zmqpp { };
 
-  zig = callPackage ../development/compilers/zig {
-    llvmPackages = llvmPackages_7;
-  };
+  zig = callPackage ../development/compilers/zig { };
 
   zimlib = callPackage ../development/libraries/zimlib { };
 
