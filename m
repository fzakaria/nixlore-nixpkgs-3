From: "Jack Chakany" <jack@chakany.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: don't install test suite artifacts
Date: Wed, 16 Dec 2026 15:19:05 +0000
Message-ID: <603233.patch.c143b9683224@nixpkgs.nixlore.dev>
In-Reply-To: <603233@nixpkgs.nixlore.dev>
References: <603233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603233/commits/c143b9683224039ab519ac68860783ee5d877716
X-GitHub-Login: chakany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Autolith, GPT-6.3 Astra
---
 pkgs/development/compilers/sbcl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index b38d56a691dd..2841bd31bd54 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -284,6 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   ''
   + lib.optionalString (!finalAttrs.purgeNixReferences) ''
+    rm -f src/runtime/embedcore-sbcl src/runtime/wrappedcore.o
     cp -r src $out/lib/sbcl
     cp -r contrib $out/lib/sbcl
     cat >$out/lib/sbcl/sbclrc <<EOF
