From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm-polly: stock llvm_10 can polly
Date: Sun, 05 Apr 2020 21:33:09 +0000
Message-ID: <84397.patch.fe457410eb62@nixpkgs.nixlore.dev>
In-Reply-To: <84397@nixpkgs.nixlore.dev>
References: <84397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84397/commits/fe457410eb628309fae3c503b02d526dc669aa93
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we keep the attributes `llvm-polly` and `clang-polly` for now
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db67df75781f..540188e74cc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7992,8 +7992,8 @@ in
       useMacosReexportHack = true;
     };
   };
-  llvm-polly = llvmPackages_latest.llvm-polly;
-  clang-polly = llvmPackages_latest.clang.override { cc = llvmPackages_latest.clang-polly-unwrapped; };
+  llvm-polly = llvmPackages_latest.llvm;
+  clang-polly = llvmPackages_latest.clang.override { cc = llvmPackages_latest.clang-unwrapped; };
 
   clang_10 = llvmPackages_10.clang;
   clang_9  = llvmPackages_9.clang;
