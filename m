From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] z88dk: does not build on aarch64 atm
Date: Tue, 20 Feb 2018 21:33:47 +0000
Message-ID: <35244.patch.f839f0fbe41b@nixpkgs.nixlore.dev>
In-Reply-To: <35244@nixpkgs.nixlore.dev>
References: <35244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35244/commits/f839f0fbe41bb1dc9ae1b40722a86254471802e9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index aa767e4a9df6..1590075dc2a0 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     description = "z80 Development Kit";
     license     = licenses.clArtistic;
     maintainers = [ maintainers.genesis ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 }
