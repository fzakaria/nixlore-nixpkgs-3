From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm: Mark lld 3.5 as broken
Date: Wed, 11 Mar 2015 03:13:09 +0000
Message-ID: <6749.patch.b809399d1a2d@nixpkgs.nixlore.dev>
In-Reply-To: <6749@nixpkgs.nixlore.dev>
References: <6749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6749/commits/b809399d1a2dc405deca34f93b453d1605b9e178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like with #6636, the hash is wrong (it's the 3.4) but fixing
that unveils other errors. Seeing that 3.6 is about to merged,
easier to just mark this broken for the time being.
---
 pkgs/development/compilers/llvm/3.5/lld.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/3.5/lld.nix b/pkgs/development/compilers/llvm/3.5/lld.nix
index 000b3c9d57a2..221b4b373d11 100644
--- a/pkgs/development/compilers/llvm/3.5/lld.nix
+++ b/pkgs/development/compilers/llvm/3.5/lld.nix
@@ -28,4 +28,5 @@ stdenv.mkDerivation {
     maintainers = [ stdenv.lib.maintainers.shlevy ];
     platforms   = stdenv.lib.platforms.all;
   };
+  broken = true;
 }
