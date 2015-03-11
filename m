From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvm: expose lld as top-level package
Date: Wed, 11 Mar 2015 03:13:08 +0000
Message-ID: <6749.patch.2d8a5bde6a5b@nixpkgs.nixlore.dev>
In-Reply-To: <6749@nixpkgs.nixlore.dev>
References: <6749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6749/commits/2d8a5bde6a5b794fcef385540a6be32231eed1c8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c701ecac74b8..97f1303ca4e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3740,6 +3740,11 @@ let
 
   lessc = callPackage ../development/compilers/lessc { };
 
+  lld = llvmPackages.lld;
+
+  lld_35 = llvmPackages_35.lld;
+  lld_34 = llvmPackages_34.lld;
+
   llvm = llvmPackages.llvm;
 
   llvm_35 = llvmPackages_35.llvm;
