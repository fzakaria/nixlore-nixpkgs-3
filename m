From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvm-polly/clang-polly: use latest llvm
Date: Wed, 20 Mar 2019 15:05:58 +0000
Message-ID: <57970.patch.0a97ce5f56f4@nixpkgs.nixlore.dev>
In-Reply-To: <57970@nixpkgs.nixlore.dev>
References: <57970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57970/commits/0a97ce5f56f4108dc661f051d483468abba153e3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9942c0954054..3e640a219831 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6741,8 +6741,8 @@ in
       };
     };
   };
-  llvm-polly = llvmPackages_8.llvm-polly;
-  clang-polly = clang_8.override { cc = llvmPackages_latest.clang-polly-unwrapped; };
+  llvm-polly = llvmPackages_latest.llvm-polly;
+  clang-polly = llvmPackages_latest.clang.override { cc = llvmPackages_latest.clang-polly-unwrapped; };
 
   clang_8  = llvmPackages_8.clang;
   clang_7  = llvmPackages_7.clang;
