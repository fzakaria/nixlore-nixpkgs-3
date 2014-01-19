From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rust: Fixed build
Date: Sun, 19 Jan 2014 20:50:04 +0000
Message-ID: <1550.patch.49dd0867a7ef@nixpkgs.nixlore.dev>
In-Reply-To: <1550@nixpkgs.nixlore.dev>
References: <1550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1550/commits/49dd0867a7ef4f39bdd48dda7efb703e1365a3c2
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index a93bf4af6132..241eddc8068d 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
   preBuild = if stdenv.isLinux then ''
     make ${target}/stage0/bin/rustc
     patchelf --interpreter ${stdenv.glibc}/lib/${stdenv.gcc.dynamicLinker} \
-             --set-rpath ${stdenv.gcc.gcc}/lib/ \
+             --set-rpath ${stdenv.gcc.gcc}/lib/:${stdenv.gcc.gcc}/lib64/ \
              ${target}/stage0/bin/rustc
   '' else null;
 
