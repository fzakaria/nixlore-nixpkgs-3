From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/71] ocamlPackages.rresult: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:47 +0000
Message-ID: <605990.patch.515be1bf7ce0@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/515be1bf7ce027fa6d69628afa3369598cae3d7e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/rresult/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/rresult/default.nix b/pkgs/development/ocaml-modules/rresult/default.nix
index a2fc0a2270a6..fadb4a5db7ad 100644
--- a/pkgs/development/ocaml-modules/rresult/default.nix
+++ b/pkgs/development/ocaml-modules/rresult/default.nix
@@ -9,11 +9,11 @@
   result,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-rresult";
   version = "0.7.0";
   src = fetchurl {
-    url = "https://erratique.ch/software/rresult/releases/rresult-${version}.tbz";
+    url = "https://erratique.ch/software/rresult/releases/rresult-${finalAttrs.version}.tbz";
     hash = "sha256-Eap/W4NGDmBDHjFU4+MsBx1G4VHqV2DPJDd4Bb+XVUA=";
   };
 
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     license = lib.licenses.isc;
     homepage = "https://erratique.ch/software/rresult";
@@ -39,4 +41,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
