From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] all-packages: add codesigning!
Date: Sun, 08 Apr 2018 23:55:41 +0000
Message-ID: <38624.patch.461317a8c91d@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/461317a8c91d5acdec5c8b1576a6c5cbb00b6074
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83e282d1002a..c2b5345889ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -111,6 +111,9 @@ with pkgs;
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  codesign = drv: if stdenv.isDarwin then darwin.codesign drv
+                  else drv;
+
   castxml = callPackage ../development/tools/castxml { };
 
   cmark = callPackage ../development/libraries/cmark { };
@@ -6551,10 +6554,10 @@ with pkgs;
   lld_5 = llvmPackages_5.lld;
   lld_6 = llvmPackages_6.lld;
 
-  lldb = llvmPackages.lldb;
-  lldb_4 = llvmPackages_4.lldb;
-  lldb_5 = llvmPackages_5.lldb;
-  lldb_6 = llvmPackages_6.lldb;
+  lldb = codesign llvmPackages.lldb;
+  lldb_4 = codesign llvmPackages_4.lldb;
+  lldb_5 = codesign llvmPackages_5.lldb;
+  lldb_6 = codesign llvmPackages_6.lldb;
 
   llvm = llvmPackages.llvm;
 
@@ -8291,11 +8294,11 @@ with pkgs;
 
   bashdb = callPackage ../development/tools/misc/bashdb { };
 
-  gdb = callPackage ../development/tools/misc/gdb {
+  gdb = codesign (callPackage ../development/tools/misc/gdb {
     guile = null;
     hurd = gnu.hurdCross;
     inherit (gnu) mig;
-  };
+  });
 
   jhiccup = callPackage ../development/tools/java/jhiccup { };
 
