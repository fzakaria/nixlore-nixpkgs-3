From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/71] ocamlPackages.ocp-ocamlres: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:39 +0000
Message-ID: <605990.patch.4499bd277559@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/4499bd277559f699dd8afc24f574165d85e55022
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140439.3iwnw7kHYGThMjA8IwsCkVgjLUOGgLRWSllMd874Wqg@z>

---
 pkgs/development/ocaml-modules/ocp-ocamlres/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
index 62d22d00cbe3..204c3c5fa5d9 100644
--- a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
+++ b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
@@ -8,13 +8,13 @@
   pprint,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-ocp-ocamlres";
   version = "0.4";
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocp-ocamlres";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1mbM9L7y51RUnU4UE/0mTgn6Noj9ea4+tPNDjGTmrmo=";
   };
 
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
   installFlags = [ "BINDIR=$(out)/bin" ];
   preInstall = "mkdir -p $out/bin";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Simple tool and library to embed files and directories inside OCaml executables";
     homepage = "https://www.typerex.org/ocp-ocamlres.html";
@@ -43,4 +45,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = lib.versionOlder ocaml.version "4.02";
   };
-}
+})
