From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-modules/generic-builder: avoid genericClosure on empty list
Date: Tue, 28 Jul 2026 14:06:06 +0000
Message-ID: <546701.patch.1bb2cd181d8a@nixpkgs.nixlore.dev>
In-Reply-To: <546701@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701/commits/1bb2cd181d8a51fd857e60d675c2fd459f6aaca5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 979ef5c6d3a4..9b2e4d27926c 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -524,7 +524,7 @@ let
   # derivation as if they were propagated from their dependencies which allows
   # pkg-config --static to work in most cases.
   allPkgconfigDepends =
-    if __propagatePkgConfigDepends then
+    if __propagatePkgConfigDepends && allPkgconfigDepends' != [ ] then
       let
         # If __onlyPropagateKnownPkgConfigModules is set, packages without
         # meta.pkgConfigModules will be filtered out, otherwise all packages in
