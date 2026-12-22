From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/71] ocamlPackages.farfadet: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:18 +0000
Message-ID: <605990.patch.188b0aa40c99@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/188b0aa40c99f9e1938ce51907a3b5c8d2e64d5a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140418.6nFpFdTDg-I_tydqzOWyByVqOSO8bMlHqsy3Efb3NKY@z>

---
 pkgs/development/ocaml-modules/farfadet/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/farfadet/default.nix b/pkgs/development/ocaml-modules/farfadet/default.nix
index ba824c8976a4..8a14e2b70ef2 100644
--- a/pkgs/development/ocaml-modules/farfadet/default.nix
+++ b/pkgs/development/ocaml-modules/farfadet/default.nix
@@ -9,12 +9,12 @@
   faraday,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-farfadet";
   version = "0.3";
 
   src = fetchurl {
-    url = "https://github.com/oklm-wsh/Farfadet/releases/download/v${version}/farfadet-${version}.tbz";
+    url = "https://github.com/oklm-wsh/Farfadet/releases/download/v${finalAttrs.version}/farfadet-${finalAttrs.version}.tbz";
     hash = "sha256-UmSabx/zRA1Oh5JcA0aNKeLNtjVT368VsaDzC651ilo=";
   };
 
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Printf-like for Faraday library";
     homepage = "https://github.com/oklm-wsh/Farfadet";
@@ -40,4 +42,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = lib.versionOlder ocaml.version "4.3";
   };
-}
+})
