From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] use gcc7-ng-msvcrt by default.
Date: Wed, 21 Nov 2018 06:56:23 +0000
Message-ID: <50869.patch.3c044d22e757@nixpkgs.nixlore.dev>
In-Reply-To: <50869@nixpkgs.nixlore.dev>
References: <50869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50869/commits/3c044d22e757419d1ec2d2fc37b05e4c192a4e6e
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9cc528937ea..9ef8dc5fec62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6092,7 +6092,7 @@ with pkgs;
   gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
 
   gccFun = callPackage ../development/compilers/gcc/7;
-  gcc = gcc7;
+  gcc = gcc7-ng-msvcrt;
   gcc-unwrapped = gcc.cc;
 
   gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
