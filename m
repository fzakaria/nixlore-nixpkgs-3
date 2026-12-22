From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/71] ocamlPackages.camlp5: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:05:14 +0000
Message-ID: <605990.patch.1238ed0e076f@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/1238ed0e076f27de3401c912dc4799b293e660a1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140514.Tyby2XIG-SclWFrW6GejrX8YsKb1msiXtQ-Hg1pDdH8@z>

---
 pkgs/development/tools/ocaml/camlp5/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index d489a9e4c68a..99c6623da593 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -67,8 +67,13 @@ stdenv.mkDerivation (
 
     prefixKey = "-prefix ";
 
+    configureFlags = [
+      "--strict"
+      "--libdir"
+      "${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib"
+    ];
+
     preConfigure = ''
-      configureFlagsArray=(--strict --libdir $out/lib/ocaml/${ocaml.version}/site-lib)
       patchShebangs ./config/find_stuffversion.pl etc/META.pl tools/ ocaml_src/tools/
     '';
 
@@ -83,6 +88,8 @@ stdenv.mkDerivation (
     '';
     dontStrip = true;
 
+    __structuredAttrs = true;
+
     meta = {
       broken = lib.versionAtLeast ocaml.version "5.4" && !lib.versionAtLeast finalAttrs.version "8.04.00";
       description = "Preprocessor-pretty-printer for OCaml";
