From: =?utf-8?q?Christian_K=C3=B6gler?= <christian.koegler@esg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Halide platforms limited to x68
Date: Sun, 29 Sep 2019 12:07:46 +0000
Message-ID: <70015.patch.8bc8184936c4@nixpkgs.nixlore.dev>
In-Reply-To: <70015@nixpkgs.nixlore.dev>
References: <70015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70015/commits/8bc8184936c4a1418d39a5b5cc87f24742bd6a25
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ARM platforms are currently not supported by Halide:

https://github.com/halide/Halide/issues/3296
---
 pkgs/development/compilers/halide/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 36c1ad0ff905..0b28b61a27b2 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -58,7 +58,7 @@ in llvmPackages.stdenv.mkDerivation {
     description = "C++ based language for image processing and computational photography";
     homepage = "https://halide-lang.org";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = [ "i686-linux" "x86_64-linux" ];
     maintainers = [ maintainers.ck3d ];
   };
 }
