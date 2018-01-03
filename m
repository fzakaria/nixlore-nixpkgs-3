From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm: recurse into package sets to build and cache contents
Date: Wed, 03 Jan 2018 15:59:35 +0000
Message-ID: <33377.patch.46904232e288@nixpkgs.nixlore.dev>
In-Reply-To: <33377@nixpkgs.nixlore.dev>
References: <33377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33377/commits/46904232e288399713416794638d83ee42583ae4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cc #33369)
---
 pkgs/top-level/all-packages.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0e749289b79..22abe68b4428 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6248,37 +6248,37 @@ with pkgs;
     stdenv = libcxxStdenv;
   };
 
-  llvmPackages_34 = callPackage ../development/compilers/llvm/3.4 {
+  llvmPackages_34 = recurseIntoAttrs (callPackage ../development/compilers/llvm/3.4 {
     isl = isl_0_12;
-  };
+  });
 
-  llvmPackages_35 = callPackage ../development/compilers/llvm/3.5 {
+  llvmPackages_35 = recurseIntoAttrs (callPackage ../development/compilers/llvm/3.5 {
     isl = isl_0_14;
-  };
+  });
 
-  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 {
+  llvmPackages_37 = recurseIntoAttrs (callPackage ../development/compilers/llvm/3.7 {
     inherit (stdenvAdapters) overrideCC;
-  };
+  });
 
-  llvmPackages_38 = callPackage ../development/compilers/llvm/3.8 {
+  llvmPackages_38 = recurseIntoAttrs (callPackage ../development/compilers/llvm/3.8 {
     inherit (stdenvAdapters) overrideCC;
-  };
+  });
 
-  llvmPackages_39 = callPackage ../development/compilers/llvm/3.9 {
+  llvmPackages_39 = recurseIntoAttrs (callPackage ../development/compilers/llvm/3.9 {
     inherit (stdenvAdapters) overrideCC;
-  };
+  });
 
-  llvmPackages_4 = callPackage ../development/compilers/llvm/4 ({
+  llvmPackages_4 = recurseIntoAttrs (callPackage ../development/compilers/llvm/4 ({
     inherit (stdenvAdapters) overrideCC;
   } // stdenv.lib.optionalAttrs stdenv.isDarwin {
     cmake = cmake.override { isBootstrap = true; };
     libxml2 = libxml2.override { pythonSupport = false; };
     python2 = callPackage ../development/interpreters/python/cpython/2.7/boot.nix { inherit (darwin) CF configd; };
-  });
+  }));
 
-  llvmPackages_5 = callPackage ../development/compilers/llvm/5 {
+  llvmPackages_5 = recurseIntoAttrs (callPackage ../development/compilers/llvm/5 {
     inherit (stdenvAdapters) overrideCC;
-  };
+  });
 
   manticore = callPackage ../development/compilers/manticore { };
 
