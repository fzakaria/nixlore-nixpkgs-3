From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcxx[abi]: use passed-in stdenv to build
Date: Mon, 23 Mar 2015 02:31:18 +0000
Message-ID: <6942.patch.e07d302fca61@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942/commits/e07d302fca61a4f0d9407ef7e87bea8bbb2e8fd9
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build failure on darwin, #6934
---
 pkgs/development/compilers/llvm/3.6/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.6/default.nix b/pkgs/development/compilers/llvm/3.6/default.nix
index 624fc68c21ad..e72e86170167 100644
--- a/pkgs/development/compilers/llvm/3.6/default.nix
+++ b/pkgs/development/compilers/llvm/3.6/default.nix
@@ -28,8 +28,12 @@ let
 
     lldb = callPackage ./lldb.nix {};
 
-    libcxx = callPackage ./libc++ {};
+    libcxx = callPackage ./libc++ {
+      inherit stdenv;
+    };
 
-    libcxxabi = callPackage ./libc++abi.nix {};
+    libcxxabi = callPackage ./libc++abi.nix {
+      inherit stdenv;
+    };
   };
 in self
