From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] boo: mark as broken
Date: Thu, 23 Jun 2016 18:19:27 +0000
Message-ID: <16462.patch.8696667f1e1f@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462/commits/8696667f1e1fc897744e5beb0a33f07258262e63
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With mono-4.0.4.1, the build fails with 1 non-fatal errors.
---
 pkgs/development/compilers/boo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/boo/default.nix b/pkgs/development/compilers/boo/default.nix
index c57d4de87678..68d3e4d12ed1 100644
--- a/pkgs/development/compilers/boo/default.nix
+++ b/pkgs/development/compilers/boo/default.nix
@@ -41,5 +41,6 @@ in stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "The Boo Programming Language";
     platforms = platforms.linux;
+    broken = true;
   };
 }
