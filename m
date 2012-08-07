From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] patch scala shebang.
Date: Tue, 07 Aug 2012 04:58:44 +0000
Message-ID: <89.patch.44102898129b@nixpkgs.nixlore.dev>
In-Reply-To: <89@nixpkgs.nixlore.dev>
References: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89/commits/44102898129b2d631549abcd67ab18f143f673ba
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index 340076cc1378..7a3dccd3dd84 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     rm bin/*.bat
+    patchShebangs bin
     mv * $out
   '';
 
