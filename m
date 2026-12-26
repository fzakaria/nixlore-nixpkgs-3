From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] zluda: fix rust 1.100 build
Date: Sat, 26 Dec 2026 20:32:06 +0000
Message-ID: <607759.patch.f647fff393f3@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/f647fff393f38b5a0696cf93eb2ac0eb66f3cd5a
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zluda/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
index eba3ea841d5e..20d4855a40cc 100644
--- a/pkgs/by-name/zl/zluda/package.nix
+++ b/pkgs/by-name/zl/zluda/package.nix
@@ -15,6 +15,7 @@
   libedit,
   rustPlatform,
   stdenv,
+  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,6 +31,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fetchLFS = true;
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/vosen/ZLUDA/commit/d14b65b8ee8f766d2469080bcd0ee4a0c60ae0a9.patch";
+      hash = "sha256-K+cXAwmULHVMDkvydojkjXxxCurOEeI2h8VQsM4+ANI=";
+    })
+  ];
+
   buildInputs = [
     rocmPackages.clr
     rocmPackages.miopen
