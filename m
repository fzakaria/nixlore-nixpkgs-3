From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add platforms.all
Date: Sat, 18 Aug 2018 03:39:48 +0000
Message-ID: <45292.patch.65bb0b23b905@nixpkgs.nixlore.dev>
In-Reply-To: <45292@nixpkgs.nixlore.dev>
References: <45292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45292/commits/65bb0b23b9051a5732bb1baa688c679895c92f07
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/ecos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
index 44bc3c46ccdf..645a865eb955 100644
--- a/pkgs/development/libraries/science/math/ecos/default.nix
+++ b/pkgs/development/libraries/science/math/ecos/default.nix
@@ -11,12 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "11v958j66wq30gxpjpkgl7n3rvla845lygz8fl39pgf1vk9sdyc7";
   };
 
-  doCheck = true;
-
   buildPhase = ''
     make all shared
   '';
 
+  doCheck = true;
   checkPhase = ''
     make test
     ./runecos
@@ -32,6 +31,7 @@ stdenv.mkDerivation rec {
     description = "A lightweight conic solver for second-order cone programming";
     homepage = https://www.embotech.com/ECOS;
     license = licenses.gpl3;
+    platforms = platforms.all;
     maintainers = [ maintainers.bhipple ];
   };
 }
