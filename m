From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages: change default to 3.9
Date: Wed, 16 Nov 2016 11:50:31 +0000
Message-ID: <20461.patch.61819e00c30a@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461/commits/61819e00c30a3f1cb49ef958b923848b6bfb3fab
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7d7f9a5d024..5af6598434e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5036,9 +5036,11 @@ in
   llvm_35 = llvmPackages_35.llvm;
   llvm_34 = llvmPackages_34.llvm;
 
-  llvmPackages = recurseIntoAttrs llvmPackages_37;
+  _llvmPackages = if stdenv.isDarwin then llvmPackages_37 else llvmPackages_39;
 
-  llvmPackagesSelf = llvmPackages_34.override {
+  llvmPackages = recurseIntoAttrs _llvmPackages;
+
+  llvmPackagesSelf = _llvmPackages.override {
     stdenv = libcxxStdenv;
   };
 
