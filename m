From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] ocamlPackages.zarith: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:19 +0000
Message-ID: <604836.patch.ce1e90452b65@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/ce1e90452b6593facf3b4c9ef98d8e2f28e52622
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225219.qvENOZeGaJn1XjSFJJmmRBmt497L4FDiTLTsoJ2jBpA@z>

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
