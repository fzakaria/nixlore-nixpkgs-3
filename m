From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/71] ocamlPackages.zarith: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:05:04 +0000
Message-ID: <605990.patch.2cb5bf13a6c6@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/2cb5bf13a6c632efa342d31a209c32763cee598e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140504.r9H7YzXwutaJ_davxJc-w5Z4KuJEZYQoAMjNb2mn_j8@z>

---
 pkgs/development/ocaml-modules/zarith/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/zarith/default.nix b/pkgs/development/ocaml-modules/zarith/default.nix
index 1eebb509e83c..49d3c22e71f8 100644
--- a/pkgs/development/ocaml-modules/zarith/default.nix
+++ b/pkgs/development/ocaml-modules/zarith/default.nix
@@ -35,10 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
   dontAddPrefix = true;
   dontAddStaticConfigureFlags = true;
   configurePlatforms = [ ];
-  configureFlags = [ "-installdir ${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib" ];
+  configureFlags = [
+    "-installdir"
+    "${placeholder "out"}/lib/ocaml/${ocaml.version}/site-lib"
+  ];
 
   preInstall = "mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fast, arbitrary precision OCaml integers";
     homepage = "https://github.com/ocaml/Zarith";
