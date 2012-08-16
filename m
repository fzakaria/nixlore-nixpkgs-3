From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch scala shebang.
Date: Thu, 16 Aug 2012 08:52:39 +0000
Message-ID: <104.patch.44ac9c20e9d2@nixpkgs.nixlore.dev>
In-Reply-To: <104@nixpkgs.nixlore.dev>
References: <104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104/commits/44ac9c20e9d25a8fe94df879a556cad4599a9c4b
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
 
