From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/71] ocamlPackages.ocurl: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:41 +0000
Message-ID: <605990.patch.a03c943904a4@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a03c943904a47d287b5b92bfef108aaa42a99411
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140441.9JljBitsh43Nb31kh8IVedDguuOxTn3eXeEQy2Et86Q@z>

---
 pkgs/development/ocaml-modules/ocurl/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
index 7647ea47eca9..c6acd78617ac 100644
--- a/pkgs/development/ocaml-modules/ocurl/default.nix
+++ b/pkgs/development/ocaml-modules/ocurl/default.nix
@@ -10,12 +10,12 @@
   lwt_ppx,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocurl";
   version = "0.9.2";
 
   src = fetchurl {
-    url = "https://github.com/ygrek/ocurl/releases/download/${version}/ocurl-${version}.tar.gz";
+    url = "https://github.com/ygrek/ocurl/releases/download/${finalAttrs.version}/ocurl-${finalAttrs.version}.tar.gz";
     hash = "sha256-4DWXGMh02s1VwLWW5d7h0jtMOUubWmBPGm1hghfWd2M=";
   };
 
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   createFindlibDestdir = true;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml bindings to libcurl (deprecated)";
     license = lib.licenses.mit;
@@ -44,4 +47,4 @@ stdenv.mkDerivation rec {
     platforms = ocaml.meta.platforms or [ ];
     broken = lib.versionOlder ocaml.version "4.04";
   };
-}
+})
