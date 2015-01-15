From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] don't use cpphs by default on darwin
Date: Thu, 15 Jan 2015 21:42:02 +0000
Message-ID: <5792.patch.ed1ca3928ded@nixpkgs.nixlore.dev>
In-Reply-To: <5792@nixpkgs.nixlore.dev>
References: <5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5792/commits/ed1ca3928dedf664bb33a34e9ec86aff07e76de1
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 7290bb947e15..c0c3be07df30 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -40,7 +40,7 @@
 , checkPhase ? "", preCheck ? "", postCheck ? ""
 , preFixup ? "", postFixup ? ""
 , coreSetup ? false # Use only core packages to build Setup.hs.
-, useCpphs ? stdenv.isDarwin
+, useCpphs ? false
 }:
 
 assert pkgconfigDepends != [] -> pkgconfig != null;
