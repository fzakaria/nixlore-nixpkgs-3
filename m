From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/71] ocamlPackages.lem: enable structuredAttrs, strictDeps, use finalAttrs, tag
Date: Tue, 22 Dec 2026 14:04:31 +0000
Message-ID: <605990.patch.e2e083ca0015@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e2e083ca0015b9e05271905d56f07a4970cdc916
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140431.0BQMiLiwVQJe50oHObwEsRXzjcGRk0pyGr562hEJ8p4@z>

---
 pkgs/development/ocaml-modules/lem/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
index dd711fb3d258..31012ea4ccd9 100644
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
@@ -52,4 +56,4 @@ stdenv.mkDerivation rec {
     platforms = ocaml.meta.platforms;
     broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
