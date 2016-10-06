From: "dipinhora" <dipin@sendence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] darwin stdenv: pass along llvm for cc-wrapper.
Date: Thu, 06 Oct 2016 22:15:05 +0000
Message-ID: <19312.patch.833afce3d462@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312/commits/833afce3d4628d2206a53e4403c0a1bed8b4a003
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 09d9ed23b3f8..35b72ae1a5ff 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -285,6 +285,7 @@ in rec {
       inherit (pkgs.darwin) dyld;
       cc   = pkgs.llvmPackages.clang-unwrapped;
       libc = pkgs.darwin.Libsystem;
+      llvm = pkgs.llvmPackages.clang-unwrapped.llvm;
     };
 
     extraBuildInputs = with pkgs; [ darwin.CF libcxx ];
