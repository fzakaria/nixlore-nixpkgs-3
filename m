From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/71] ocamlPackages.lem: enable structuredAttrs, strictDeps, use finalAttrs, tag, remove meta.broken
Date: Tue, 22 Dec 2026 14:04:31 +0000
Message-ID: <605990.patch.08131536b057@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/08131536b057b81ef2dacac385da995e10fa31fc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lem/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
index dd711fb3d258..a640d2e81b93 100644
--- a/pkgs/development/ocaml-modules/lem/default.nix
+++ b/pkgs/development/ocaml-modules/lem/default.nix
@@ -10,14 +10,14 @@
   zarith,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-lem";
   version = "2025-03-13";
 
   src = fetchFromGitHub {
     owner = "rems-project";
     repo = "lem";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-ZV2OiFonMlNzqtsumMQ8jzY9/ATaZxiNHZ7JzOfGluY=";
   };
 
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
     num
   ];
 
+  strictDeps = true;
+
   installFlags = [ "INSTALL_DIR=$(out)" ];
 
   createFindlibDestdir = true;
@@ -40,6 +42,8 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/lem --set LEMLIB $out/share/lem/library
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/rems-project/lem";
     description = "Tool for lightweight executable mathematics";
@@ -50,6 +54,5 @@ stdenv.mkDerivation rec {
       gpl2
     ];
     platforms = ocaml.meta.platforms;
-    broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
