From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/71] ocamlPackages.simple-diff: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:50 +0000
Message-ID: <605990.patch.7f4b2276c0b7@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7f4b2276c0b73819c6be5d5ba54cc5bdaca89925
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140450.wPVt5b4fuqzGgY_stcXP9u-7qyJPsyZuAe1_khTPiJc@z>

---
 pkgs/development/ocaml-modules/simple-diff/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/simple-diff/default.nix b/pkgs/development/ocaml-modules/simple-diff/default.nix
index 49468522169e..440b0df32a50 100644
--- a/pkgs/development/ocaml-modules/simple-diff/default.nix
+++ b/pkgs/development/ocaml-modules/simple-diff/default.nix
@@ -9,14 +9,14 @@
   re,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-simple-diff";
   version = "0.3";
 
   src = fetchFromGitHub {
     owner = "gjaldon";
     repo = "simple_diff";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OaKECUBCCt9KfdRJf3HcXTUJVxKKdYtnzOHpMPOllrk=";
   };
 
@@ -33,10 +33,12 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/gjaldon/simple_diff";
     description = "Simple_diff is a pure OCaml diffing algorithm";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ ulrikstrid ];
   };
-}
+})
