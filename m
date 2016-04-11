From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.haste-compiler: fix build issue in #14581
Date: Mon, 11 Apr 2016 16:25:13 +0000
Message-ID: <14603.patch.c3860bf00813@nixpkgs.nixlore.dev>
In-Reply-To: <14603@nixpkgs.nixlore.dev>
References: <14603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14603/commits/c3860bf00813b83f5879b675924bc3bd8c4bf0d2
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/haste/haste-compiler.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/haste/haste-compiler.nix b/pkgs/development/tools/haskell/haste/haste-compiler.nix
index 54a247af6284..f9aa5abae574 100644
--- a/pkgs/development/tools/haskell/haste/haste-compiler.nix
+++ b/pkgs/development/tools/haskell/haste/haste-compiler.nix
@@ -1,4 +1,5 @@
-{ overrideCabal
+{ mkDerivation
+, overrideCabal
 , super-haste-compiler
 }:
 
