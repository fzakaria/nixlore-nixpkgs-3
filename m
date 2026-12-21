From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] merlin: do not redundantly set strictDeps, modernize
Date: Mon, 21 Dec 2026 14:41:50 +0000
Message-ID: <605566.patch.a5c2aa09c7ef@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/a5c2aa09c7ef558fedb38dfa494930d85dc37045
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144150.wQJH1gtbevOUoLUSV6q9GkdNjd4E_BYMvJLP2kxeIOw@z>

---
 pkgs/development/tools/ocaml/merlin/4.x.nix     |  2 --
 pkgs/development/tools/ocaml/merlin/default.nix | 10 ++++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 26aaeae95127..1be743a78e8d 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -72,8 +72,6 @@ buildDunePackage {
       })
     ];
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     menhir
     jq
diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
index 797c2dbdd71e..e53ca230cf01 100644
--- a/pkgs/development/tools/ocaml/merlin/default.nix
+++ b/pkgs/development/tools/ocaml/merlin/default.nix
@@ -13,13 +13,13 @@
   menhirSdk,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "merlin";
   version = "3.8.0";
 
   src = fetchurl {
-    url = "https://github.com/ocaml/merlin/releases/download/v${version}/merlin-${version}.tbz";
-    sha256 = "sha256-wmBGNwXL3BduF4o1sUXtAOUHJ4xmMvsWAxl/QdNj/28=";
+    url = "https://github.com/ocaml/merlin/releases/download/v${finalAttrs.version}/merlin-${finalAttrs.version}.tbz";
+    hash = "sha256-wmBGNwXL3BduF4o1sUXtAOUHJ4xmMvsWAxl/QdNj/28=";
   };
 
   minimalOCamlVersion = "4.02.3";
@@ -37,8 +37,6 @@ buildDunePackage rec {
     })
   ];
 
-  strictDeps = true;
-
   buildInputs = [
     dot-merlin-reader
     yojson
@@ -54,4 +52,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
