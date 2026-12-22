From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/71] ocamlPackages.process: enable structuredAttrs, use finalAttrs, tag
Date: Tue, 22 Dec 2026 14:04:44 +0000
Message-ID: <605990.patch.e3f3d042bc4c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e3f3d042bc4c5401fd4a8a2d2ada55172dba309c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140444.PQYnbyE4WHKt9Ms1UM1Wn6I72xibi3G8NAaSG7pYbwQ@z>

---
 pkgs/development/ocaml-modules/process/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/process/default.nix b/pkgs/development/ocaml-modules/process/default.nix
index 68a1eaf5777c..01502a4c38c7 100644
--- a/pkgs/development/ocaml-modules/process/default.nix
+++ b/pkgs/development/ocaml-modules/process/default.nix
@@ -7,14 +7,14 @@
   ocamlbuild,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-process";
   version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "dsheets";
     repo = "ocaml-process";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-S7FWE1TAVBlmAqOW/nwDIZ2TN6QIytQSwOylXKBqNFQ=";
   };
 
@@ -27,11 +27,13 @@ stdenv.mkDerivation rec {
 
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Easy process control in OCaml";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     inherit (ocaml.meta) platforms;
   };
-}
+})
