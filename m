From: "Colin Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: Remove pkg/obj directory from the build outputs.
Date: Mon, 24 Sep 2018 03:47:43 +0000
Message-ID: <47260.patch.cdeb26ee769b@nixpkgs.nixlore.dev>
In-Reply-To: <47260@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260/commits/cdeb26ee769b04e6495eccc5b7e22906d08206f6
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be causing the go package to be roughly 900MB in size.
---
 pkgs/development/compilers/go/1.11.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
index e4872597e79c..56d363f1015f 100644
--- a/pkgs/development/compilers/go/1.11.nix
+++ b/pkgs/development/compilers/go/1.11.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     rm -r $out/share/go/pkg/bootstrap
+    rm -r $out/share/go/pkg/obj
     ln -s $out/share/go/bin $out/bin
   '';
 
