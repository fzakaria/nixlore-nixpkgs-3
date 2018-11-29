From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] llvmPackages_*: Make sure all the way up to the top is an extensibleAttrset
Date: Thu, 29 Nov 2018 06:14:24 +0000
Message-ID: <51213.patch.5e5ffaf0cc58@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/5e5ffaf0cc580e0647214ec360c0c2f21acf54ad
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.7/default.nix | 2 +-
 pkgs/development/compilers/llvm/3.8/default.nix | 2 +-
 pkgs/development/compilers/llvm/3.9/default.nix | 2 +-
 pkgs/development/compilers/llvm/4/default.nix   | 2 +-
 pkgs/development/compilers/llvm/5/default.nix   | 2 +-
 pkgs/development/compilers/llvm/6/default.nix   | 2 +-
 pkgs/development/compilers/llvm/7/default.nix   | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.7/default.nix b/pkgs/development/compilers/llvm/3.7/default.nix
index 3c557711449f..bcee49d6f4b5 100644
--- a/pkgs/development/compilers/llvm/3.7/default.nix
+++ b/pkgs/development/compilers/llvm/3.7/default.nix
@@ -56,4 +56,4 @@ let
     libcxxabi = callPackage ./libc++abi.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/3.8/default.nix b/pkgs/development/compilers/llvm/3.8/default.nix
index a848c8b9252b..b5f4eaa380d2 100644
--- a/pkgs/development/compilers/llvm/3.8/default.nix
+++ b/pkgs/development/compilers/llvm/3.8/default.nix
@@ -56,4 +56,4 @@ let
     libcxxabi = callPackage ./libc++abi.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/3.9/default.nix b/pkgs/development/compilers/llvm/3.9/default.nix
index 752790cdd853..df2f6e21bf91 100644
--- a/pkgs/development/compilers/llvm/3.9/default.nix
+++ b/pkgs/development/compilers/llvm/3.9/default.nix
@@ -56,4 +56,4 @@ let
     libcxxabi = callPackage ./libc++abi.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
index 9651dbb72f4d..4228a4d42b25 100644
--- a/pkgs/development/compilers/llvm/4/default.nix
+++ b/pkgs/development/compilers/llvm/4/default.nix
@@ -71,4 +71,4 @@ let
     openmp = callPackage ./openmp.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
index 68ee80fa7a62..79d7924f7156 100644
--- a/pkgs/development/compilers/llvm/5/default.nix
+++ b/pkgs/development/compilers/llvm/5/default.nix
@@ -89,4 +89,4 @@ let
     openmp = callPackage ./openmp.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/6/default.nix b/pkgs/development/compilers/llvm/6/default.nix
index 5ee551f6b6b1..23073da975f9 100644
--- a/pkgs/development/compilers/llvm/6/default.nix
+++ b/pkgs/development/compilers/llvm/6/default.nix
@@ -89,4 +89,4 @@ let
     openmp = callPackage ./openmp.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index 5446f1b362a9..753fff27dd6d 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -89,4 +89,4 @@ let
     openmp = callPackage ./openmp.nix {};
   });
 
-in { inherit tools libraries; } // libraries // tools
+in stdenv.lib.makeExtensible (_: _: { inherit tools libraries; } // tools // libraries)
