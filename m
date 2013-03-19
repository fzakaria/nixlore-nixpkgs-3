From: "Rommel M. Martinez" <rmm@meta.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Add call to chicken in all-packages.nix
Date: Tue, 19 Mar 2013 15:08:03 +0000
Message-ID: <396.patch.9181e9746a3a@nixpkgs.nixlore.dev>
In-Reply-To: <396@nixpkgs.nixlore.dev>
References: <396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396/commits/9181e9746a3ab1306135ab51e42397ee70c354f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d3e4cca9a24..5e6d3f4b7453 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1929,6 +1929,8 @@ let
 
   bigloo = callPackage ../development/compilers/bigloo { };
 
+  chicken = callPackage ../development/compilers/chicken { };
+
   ccl = builderDefsPackage ../development/compilers/ccl {};
 
   clangUnwrapped = callPackage ../development/compilers/llvm/clang.nix {
